"""Two-handed execution animation on the existing armored hero rig."""
from pathlib import Path
import math
def helpers(name, stop):
    code = Path("Studio",name+".py").read_text()
    exec(code[:code.index(stop)],globals())
helpers("art",'exec(open("Studio/actors')
helpers("actors",'exec(open("Studio/rig')
helpers("rig","legacy=sheet")

# keyframes at ready, preload, bite, drive, shear, follow-through and recovery
times=[0,4,8,12,17,20,23]
angles=[
 [40,-98,-63,-24,24,49,22],
 [27,11,1,1,-2,-18,27],
 [38,63,38,5,-45,-69,14],
 [39,-42,-23,-10,5,12,39],
 [44,41,20,-14,23,42,37],
 [16,-116,-49,20,-20,-78,9]]
leans=[[2,-6,-2,7,10,7,2],[4,-8,0,9,12,8,1],[2,4,9,5,-4,-7,1],[3,7,8,6,9,9,2],[4,-7,0,6,12,14,4],[2,-10,3,7,-4,-8,1]]
bends=[[0,-2,-3,3,10,12,0],[1,8,6,5,5,4,1],[3,9,11,6,-2,0,2],[2,6,12,13,12,9,2],[1,3,8,1,7,12,2],[-1,-6,-7,-3,-9,-6,-2]]
def interp(t,vals):
 i=next(i for i in range(6) if times[i+1]>=t)
 a=(t-times[i])/(times[i+1]-times[i])
 return round(vals[i]+(vals[i+1]-vals[i])*a*a*(3-2*a))
def saw_stance(t,k):
 return (interp(t,leans[k]),interp(t,bends[k]),interp(t,[8,11,13,16,14,11,9])+int(k==4)*2,
         interp(t,[0,-6,-5,2,6,4,0])*(-1 if k in [2,3] else 1),8+int(5*math.sin(t*.6)))
def saw_arms(x,y,t,k):
 a=math.radians(interp(t,angles[k]))
 # Rear hand and front guide ride different arcs around the shoulders.
 hx=x+interp(t,[2,-1,7,10,9,6,2])
 hy=y+interp(t,[9,-6 if k in [0,5] else 4,2,5,6,5,8])+(t%2 if 8<t<18 else 0)
 if k==3:hy-=4
 if k==0 and t>11:hy-=4
 if k==2 and t<12:hy+=2
 if k==4:hx-=2
 ux,uy=math.cos(a),math.sin(a)
 def pt(r,w=0):return round(hx+ux*r-uy*w),round(hy+uy*r+ux*w)
 end=min(38,int((96-hx-abs(uy)*3)/max(.06,ux)),int((hy+2)/max(.06,-uy)))
 ex=x+10;ey=y+12
 limb(x+3,y+1,ex,ey,7,D,blue)
 limb(ex,ey,*pt(12,-7),6,steel,shade)
 # Track, nose, hooked teeth on opposite runs of the chain.
 l(*pt(4),*pt(end),K,11);l(*pt(4),*pt(end),S,8)
 l(*pt(5),*pt(end),steel,5);l(*pt(12),*pt(end-2),O,2)
 joint(*pt(end),4,steel,Y)
 for side in (-1,1):
  for j in range(12,end-1,4):
   at=j+(t*side)%4
   poly(bone,pt(at,4*side),pt(at+side*2,7*side),pt(at+3,4*side))
 poly(K,pt(-6,-7),pt(11,-9),pt(15,-3),pt(13,7),pt(-6,8))
 poly(O,pt(-5,-6),pt(9,-7),pt(12,-3),pt(11,5),pt(-4,6))
 l(*pt(-3,-5),*pt(8,-6),Y,2)
 for j in [3,6,9]: l(*pt(j,-3),*pt(j-1,3),K,2)
 l(*pt(10,-10),*pt(15,8),K,3);l(*pt(12,-9),*pt(16,6),blue,2)
 joint(*pt(9,-8),4,steel,bone)
 # Forward stroke and counterweight.
 elbow=(x-10+int(8*ux),y+9+round(uy*8))
 limb(x-6,y,*elbow,7,steel,shade);limb(*elbow,*pt(-3,1),7,steel,blue)
 joint(*pt(-4,1),4,M,S)
 if 6<t<19:
  l(*pt(3,8),*pt(1,10+t%3),Y,2)
  l(*pt(7,7),*pt(6,9),W)
sheet=Image.new("RGBA",(3072,768))
for cut in range(6):
 frames=set()
 for t in range(24):
  pose('saw',t,variant=cut)
  assert im.getbbox()[2]<127,(t,k if False else cut)
  stamp(cut*24+t)
  frames.add(im.tobytes())
 assert len(frames)>=21,len(frames)
 print("Execution",cut,len(frames),"unique drawings")
sheet.save("Source/art/saw.png")

