"""Hand-lettered second line and riveted backing."""
from brood import *
import brood as b
canvas((214,26))
poly(K,(0,3),(213,0),(204,20),(3,21))
poly('#72091f',(3,3),(210,1),(200,19),(0,20))
for i in range(36):
 x=R.randint(5,195);y=R.randint(1,17)
 line((x,y),(x+R.randint(1,12),y),meat if i%2 else D)
 if i%3==0:line((x,18),(x,R.randint(19,25)),meat,2)
alphabet={'A':[14,17,17,31,17,17,17],'C':[15,16,16,16,16,16,15],'R':[30,17,17,30,20,18,17],'N':[17,25,25,21,19,19,17],'G':[14,17,16,23,17,17,14],'E':[31,16,16,30,16,16,31],'D':[30,17,17,17,17,17,30],'I':[14,4,4,4,4,4,14],'T':[31,4,4,4,4,4,4],'O':[14,17,17,17,17,17,14]}
for i,char in enumerate('CARNAGE EDITION'):
 if char==' ':continue
 for j,row in enumerate(alphabet[char]):
  for k in range(5):
   if row & (16>>k):
    u=12+i*12+k*2-j//3;v=4+j*2
    b.d.rectangle((u,v+1,u+2,v+2),K)
    b.d.rectangle((u,v,u+2,v+1),bone if j<4 else '#ff8754')
    if R.random()<.05:b.d.point((u,v),meat)
for x in [5,197]:oval(x,10,2,2,K);oval(x,9,1,1,zinc)
b.im.save(out/'masthead.png')
