# Additional authored poses. Sidearm keys are relative to the facing half-plane.
legacy=sheet
sheet=Image.new("RGBA",(24*128,9*128))
idx=0
for state,n in [('watch',8),('adjust',8),('brace',8),('recoil',6),('flick',8),('draw',5),('holster',5),('rise',6),('plunge',6),('boost',6)]:
 frames[state]=[3000+idx,n]
 for t in range(n):
  pose(state,t);stamp(idx);idx+=1
for back in [0,1]:
 for j in range(17):
  for t in range(3):
   canvas()
   a=(j-8)*math.pi/16
   def pt(r,w=0):
    return (round(47+math.cos(a)*(r-t*2)-math.sin(a)*w),round(54+math.sin(a)*(r-t*2)+math.cos(a)*w))
   if back:
    limb(34,50,45,59,8,D,blue)
    limb(45,59,*pt(14,6),7,M,shade)
    joint(40,54,6,steel,bone)
   else:limb(34,56,*pt(6,5),7,steel,shade)
   l(*pt(-1),*pt(29),K,8);l(*pt(4,-2),*pt(29,-2),S,3)
   l(*pt(11,4),*pt(26,4),D,5);l(*pt(13,4),*pt(24,4),blue,2)
   poly(steel,pt(-3,-6),pt(17,-6),pt(19,5),pt(-3,6))
   l(*pt(-2,-5),*pt(16,-5),S,2);l(*pt(4,-2),*pt(14,-2),A,2)
   l(*pt(27,-4),*pt(27,4),M,4);joint(*pt(2,5),4,M,S)
   l(*pt(12-t*3,5),*pt(21-t*3,5),O,5)
   for n in range(3):l(*pt(13-t*3+n*3,4),*pt(13-t*3+n*3,7),K)
   if t==1:b(46,45,5,3,Y)
   if t==2:poly(Y,pt(26,-8),pt(45,0),pt(26,8));l(*pt(26),*pt(40),W,3)
   stamp(72+back*51+j*3+t)
for i,m in enumerate([4,8,1,6,13,16,5,20,0,1,0,21]):
 for t in range(2):
  pose('blade',t,m,i%4,i)
  stamp(180+i*2+t)
sheet.save('Source/art/kinetic.png')
sheet=legacy
