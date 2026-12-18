from PIL import Image
from forms import forms
im=Image.open('Source/art/duel.png')
def cell(n):
 x=n%24*128;y=n//24*128
 return im.crop((x,y,x+128,y+128))
def unique(cells):
 return len(set(cell(i).tobytes() for i in cells))
for i,form in enumerate(forms):
 start=i*36+(144 if i==28 else 0)
 cells=list(range(start,start+36))
 print(form[0],unique(cells),[unique(cells[f::9]) for f in range(9)])
for k in range(3):print('scout',k,[unique(range(1008+48*k+j*6,1014+48*k+j*6)) for j in range(8)])
for n in range(1188):
 box=cell(n).getbbox()
 if not box or min(box[:2])==0 or max(box[2:])==128:print('border',n,box)

