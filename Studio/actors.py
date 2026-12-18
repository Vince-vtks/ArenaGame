# Pixel atlas. Each cell has the same foot pivot at (40,76).
steel='344461';blue='698aa9';bone='e8e5cb';shade='abaeaa';red='ed482b'
def joint(x,y,r,c,h):
 e(x,y,r+1,r+1,K);e(x,y,r,r,c);e(x,y-1,r-1,r-1,h);e(x+1,y,r-2,r-2,c)
def limb(x,y,u,v,size,c,h):
 l(x,y,u,v,K,size+3);l(x,y,u,v,c,size);l(x-1,y-1,u-1,v-1,h,max(1,size//3))
def visor(x,y,w,g):
 p(K,x,y,x+w,y-2,x+w,y+4,x+2,y+5)
 l(x+2,y+1,x+w-1,y,g,2);b(x+w-4,y,3,1,W)
def spike(x,y,u,v,c,h):
 p(K,x-5,y+1,u,v,x+4,y);p(c,x-4,y,u,v+2,x+3,y);l(x-3,y,u,v+2,h)
def boot(x,y,c,h):
 p(K,x-5,y,x-5,y-7,x+2,y-7,x+8,y-4,x+8,y)
 b(x-4,y-5,8,4,c);b(x-3,y-5,6,2,h);b(x+4,y-3,3,2,h)
exec(open("Studio/rig.py").read())
exec(open("Studio/enemies.py").read())
