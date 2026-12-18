from PIL import Image
from forms import forms
im=Image.open('Source/art/legion.png')
def cell(n):
 x=n%24*128;y=n//24*128
 return im.crop((x,y,x+128,y+128))
def unique(start,count):
 return len(set(cell(i).tobytes() for i in range(start,start+count)))
for i in range(7):
 print('enemy',i,unique(384+i*68,68),[unique(396+i*68+j*10,10) for j in range(4)])
for n in range(886):
 box=cell(n).getbbox()
 if box and (min(box[:2])==0 or max(box[2:])==128):print('border',n,box)

