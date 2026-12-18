import numpy as np,wave
rate=22050
rng=np.random.default_rng(42)
def save(name,v):
 with wave.open('Source/art/'+name+'.wav','w') as w:
  w.setparams((1,2,rate,0,'NONE','NONE'))
  w.writeframes((np.tanh(v)*26000).astype('<i2').tobytes())
def tone(t,f,k):return np.sin(np.cumsum(f*np.exp(-k*t))*2*np.pi/rate)
for name,length,f,k,noise in [('shot',.14,890,30,.4),('nova',.38,350,13,.8),('boom',.7,140,6,2),('hurt',.25,260,8,1),('jump',.19,200,-5,.05),('take',.26,510,-4,.12),('click',.08,740,9,.04),('bolt',.28,580,6,.22),('hit',.1,200,30,.9)]:
 t=np.arange(int(rate*length))/rate
 n=rng.normal(size=len(t))
 if name=='boom':n=np.convolve(n,np.ones(13)/4,'same')
 save(name,(tone(t,f,k)*.62+noise*n)*np.exp(-5*t/length))
# J.S. Bach, BWV 846, Prelude, opening bars. Kroll, BGA XIV, 1866.
bars=[[48,52,55,60,64],[48,50,57,62,65],[47,50,55,62,65],[48,52,55,60,64],[48,52,57,64,69],[48,50,54,57,62],[47,50,55,62,67],[47,48,52,55,60],[45,48,52,55,60],[38,45,50,54,60],[43,47,50,55,59]]
step=3000
v=np.zeros(len(bars)*step*16)
for i,bar in enumerate(bars):
 for j,key in enumerate([0,1,2,3,4,2,3,4]*2):
  pos=(i*16+j)*step
  t=np.arange(step*4)/rate;f=440*2**((bar[key]-69)/12)
  phase=2*np.pi*t*f
  a=(np.sin(phase)+.31*np.sin(phase*2.002)+.2*np.sin(phase*3))*np.exp(-10*t)*np.minimum(1,t*400)
  if key==0:a+=np.tanh(2*np.sin(phase/2))*np.exp(-5*t)
  if j%4==0:a+=tone(t,142,10)*np.exp(-15*t)
  if j%2==0:a+=rng.normal(size=len(t))*(.36 if j%8==4 else .15)*np.exp(-30*t)
  v[(np.arange(len(t))+pos)%len(v)]+=a*.48
save('bach',v+.22*np.roll(v,3*step))
for name,dur,f,sweep,noise in [('dash',.22,390,13,.44),('slice',.16,830,18,.65),('smash',.32,185,10,1.3),('clang',.46,1360,0,.24),('guard',.16,421,-6,.2),('alarm',.31,175,-2,.19),('jet',.25,250,6,.83)]:
 t=np.arange(int(rate*dur))/rate
 v=tone(t,f,sweep)+noise*rng.normal(size=len(t))
 if name=='clang':v+=tone(t,2243,0)+tone(t,3004,0)
 save(name,.58*v*np.exp(-5*t/dur))
from forms import forms
for i in range(24+28+3):
 name='fx'+str(i)
 duration=(forms[i][2]+7)/60 if i<24 else .185+.037*(i%4)
 t=np.arange(int(rate*duration))/rate
 noise=rng.normal(size=len(t))
 grain=2+(i*7)%17
 air=np.convolve(noise,np.ones(grain)/np.sqrt(grain),'same')
 env=(1-np.exp(-t*(65+13*(i%6))))*np.exp(-t*(3.7/duration))
 bass=112+((i*137)%540)
 impact=tone(t,bass,7+i%13)
 if i in [8,10,11,12,16,21,23]:impact+=1.3*tone(t,114,10)
 if i>=24:impact+=tone(t,740+(i%7)*77,16)
 save(name,(air*.67+impact*.65)*env)
