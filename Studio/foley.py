"""Short non-musical mechanical and impact effects, two takes per cue."""
from pathlib import Path
import numpy as np, wave
rng=np.random.default_rng(814)
rate=32000
times=dict(start=.18,idle=.19,rev=.27,grind=.4,brake=.23,steel=.16,wet=.14,slice=.16,rip=.25,land=.19,burst=.28,lens=.29,prime=.1)
for name,length in times.items():
 for take in range(2):
  t=np.arange(int(rate*length))/rate
  z=t/length
  noise=rng.uniform(-1,1,len(t))
  def damp(a,n):return np.convolve(a,np.ones(n)/n,'same')
  low=damp(noise,40);dark=damp(noise,12)
  if name in ['start','idle','rev','grind','brake']:
   speeds={'start':(24,62),'idle':(62,71),'rev':(71,167),'grind':(136,103),'brake':(157,19)}
   left,right=speeds[name]
   v=left+(right-left)*z+np.sin(t*84)*5+take*5+low*25
   turns=np.cumsum(v/rate)
   pulse=np.exp(-(turns%1)*5)
   x=(pulse-.2)*1.5+dark*(.5+pulse)+noise*.32*np.exp(-(turns*4%1)*7)
   if name=='grind':x=x*.77+np.tanh(3*dark)*(.23+.3*np.sin(t*144)**2)
   if name=='start':x+=noise*np.exp(-t*45)
   if name=='brake':x*=1-z
  elif name in ['steel','prime']:
   x=.7*noise*np.exp(-z*14)+np.sin(t*(18438+t*300+take*512))*.27*np.exp(-z*4)+dark*np.exp(-abs(z-.41)*31)
  else:
   x=dark*np.exp(-z*5)
   count={'wet':12,'slice':7,'rip':41,'land':4,'burst':22,'lens':17}[name]
   for j in range(count):
    u=np.maximum(0,t-length*rng.uniform(0,.72))
    x+=np.sin(u*(rng.uniform(1200,6800)/(1+u*52)))*np.exp(-u*rng.uniform(71,190))*rng.uniform(.13,.41)*(u>0)
   if name=='slice':x+=(noise-dark)*np.exp(-((z-.24)*6)**2)*.48
   if name in ['burst','land','wet']:x+=np.tanh(9*low+np.sin(490*t/(1+3*t)))*np.exp(-z*5)*.8
   if name=='lens':x=damp(x,12)+low*1.6
  x=np.tanh(x*1.4)*np.minimum(1,z*90)*np.minimum(1,(1-z)*9)
  with wave.open(str(Path("Source/art")/f"ce_{name}{take}.wav"),"wb") as file:
   file.setparams((1,2,rate,0,'NONE','NONE'))
   file.writeframes(np.int16(27600*x).tobytes())
