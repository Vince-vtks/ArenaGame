"""Assemble the unmodified Godot captures into a standalone local index."""
from pathlib import Path
import html
p=Path('Verifica-Carnage')
listing={f.stem for f in p.glob('*.png')}
shown=set()
def cards(names):
 result=''
 for name,title in names:
  assert name in listing,name
  shown.add(name)
  result+=f'<a href="{name}.png"><img loading="lazy" src="{name}.png" width="480" height="270" alt="{html.escape(title)}"><span>{html.escape(title)}</span></a>'
 return result
def row(title,items,kind=''):
 return f'<h3>{title}</h3><section class="{kind}">'+cards(items)+'</section>'
s="""<!doctype html><html lang="it"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Iron Rebellion · Carnage Edition</title>
<style>
*{box-sizing:border-box}body{margin:0 auto;max-width:1450px;padding:4vw;background:#100e18;color:#fff4d9;font:16px/1.5 system-ui}h1{font-size:clamp(34px,6vw,86px);letter-spacing:-.05em;line-height:1;margin:0}strong,h2{color:#ff5946;text-transform:uppercase;letter-spacing:.07em}h2{border-top:1px solid #55313e;padding-top:1em;margin-top:3em}h3{margin:28px 0 6px}section{display:grid;grid-template-columns:repeat(3,1fr);gap:10px}section.pair{grid-template-columns:1fr 1fr}a{color:#ffcb77;text-decoration:none;background:#221a2b;display:block}img{image-rendering:pixelated;width:100%;height:auto;display:block}span{display:block;font:14px monospace;padding:.7em}a:focus,a:hover{outline:2px solid #ff5946}nav{display:flex;flex-wrap:wrap;gap:8px}nav a{padding:.35em 1em}p{color:#d8b8b2} @media(max-width:720px){section,section.pair{grid-template-columns:1fr}}
</style>
<strong>Iron Rebellion / 01</strong><h1>Carnage Edition</h1>
<p>Immagini di violenza in pixel art. Apri una cattura per vedere il fotogramma originale a 480 × 270.</p>
<nav><a href="#play">Campagna</a><a href="#saw">Motosega</a><a href="#foes">Bestiario</a><a href="#ui">Menu</a></nav>
<h2 id="play">Partita automatica con controller simulato</h2>"""
s+=row("Campagna", [("live-saw","Contrattacco"),("live-lens","Schizzi sulla lente"),("sync","Mirini sincronizzati"),("rise","Salita"),("parry","Parry"),("prisma","Prisma")])
s+=row("Guglia Volta",[(f'piano{i}',name) for i,name in enumerate(['Presa','Induzione','Relè','Turbine','Dinamo','Corona'])])
s+='<h2 id="saw">Allenamento · prove controllate</h2>'
for i,name in enumerate(['Biforcazione','Falciatura','Montante','Patibolo','Breccia rossa','Avvitamento']):
 s+=row(name,[(f'taglio{i}-{j:02}',title) for j,title in zip([4,9,13,17,19,23],['Preparazione','Contatto','Spinta','Separazione','Uscita','Recupero'])])
s+=row("Fucile a pompa",[('scoppio','Colpo ravvicinato'),('diagnosi','Diagnostica')],'pair')
s+='<h2 id="foes">Bestiario · prove controllate</h2>'
for i,name in enumerate('Razor Furia Iride Bastione Arpia Sisma Reggente Ago Triade Prisma'.split()):
 s+=row(name,[(f'creatura{i}','Bersaglio'),(f'morte{i}','Rottura')],'pair')
for i,name in enumerate(['Mastice','Nautilo','Sovrano']):
 s+=row(name,[(f'boss{i}','Attivo'),(f'crollo{i}','Collasso')],'pair')
s+='<h2 id="ui">Interfaccia</h2>'
s+=row("Avvio e opzioni",[(n,n.capitalize()) for n in ['menu','titolo','opzioni','sala','tecnica']])
s+=row('Altre catture della partita',[(n,n) for n in sorted(listing-shown)])
assert shown==listing
(p/'Galleria.html').write_text(s+'</html>',encoding='utf8')
print(len(shown),'PNG')
