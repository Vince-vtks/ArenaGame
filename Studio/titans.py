# Three grafted sentinels. Retain the old engine housings under living armor.
for side in [-1,1]:
 x=64+side*31
 if j==0:
  for i in range(3):
   u=x+side*(i*10-10)
   spike(u,37,u+side*11,7+i*4,c,h)
   joint(u,38,7,s,h)
  limb(x,50,x+side*22,59,12,s,h)
  plate(x+side*18-8,46,16,24,c,h,D)
  for n in range(3):l(x+side*18-6,52+n*5,x+side*18+5,52+n*5,s,2)
 elif j==1:
  u=64+side*62
  p(s,x,29,u,2,u-5*side,42,x+side*10,66,x-6*side,55)
  for i in range(4):
   l(u-side*(2+i*4),8+i*7,x-side*4,34+i*6,h,3)
   l(u-side*(2+i*4),9+i*7,x-side*4,35+i*6,c)
  joint(x,39,12,s,h);joint(x,39,7,T,A)
  for n in range(3):
   u=x+side*(n*6-6);l(u,60,u+side*14,81-n*3,A,2)
 else:
  for i in range(3):
   u=x+side*(i*9-8)
   spike(u,34,u+side*12,2+i*5,'831e51','ff934a')
   l(u,31,u+side*9,8+i*5,Y)
  joint(x,43,17,s,h);joint(x,43,10,c,O)
  limb(x,48,x+side*22,62,14,c,h)
  joint(x+side*19,61,11,s,Y)
  for n in range(3):
   u=x+side*(13+n*6);spike(u,63,u-side*4,89-n*3,c,h)
if j==0:
 p(s,38,44,90,44,86,71,42,71)
 for i in range(7):
  spike(44+i*7,53,43+i*7,66,bone,W)
  spike(44+i*7,70,43+i*7,60,shade,bone)
 p(c,34,32,55,18,77,18,94,32,87,52,43,52)
 visor(41,36,45,Y)
 for i in range(4):b(57+i*4,22,2,7,s)
elif j==1:
 e(64,46,22,24,D);e(64,46,19,21,T);e(64,46,15,18,A);e(64,46,11,15,K)
 e(64,46,4,12,W);e(61,41,3,3,A)
 for i in range(3):spike(55+i*9,28,47+i*17,4+i%2*4,T,W)
else:
 for i in [-2,-1,0,1,2]:spike(64+i*7,27,64+i*10,1+abs(i)*3,s,Y)
 p('ce725a',44,25,84,25,82,52,76,54,74,67,54,67,52,54,46,52)
 for z in [-1,1]:
  p(K,64+z*2,39,64+z*19,31,64+z*14,47,64+z*4,45)
  l(64+z*4,41,64+z*16,36,Y,3)
 for i in range(4):b(56+i*5,54,3,12,D)
 joint(64,26,6,s,Y)
