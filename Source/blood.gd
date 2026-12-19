extends RefCounted

# Screen droplets and inert bodies never participate in combat collisions.
const REDS=[Color("740b31"),Color("aa0b31"),Color("d71e36"),Color("fa3841"),Color("ff7258")]
const PRESETS=["DISATTIVATO","MODERATO","BRUTALE","CARNAGE"]
# volume, lens, opacity, lifetime, density, shake, dismemberment
const VALUES=[[0,0,0,0,0,30,0],[40,1,35,35,40,50,0],[75,1,65,70,75,80,1],[100,1,90,100,100,100,1]]
const CAPS=[460,64,126,6]
# World spray and lens have independent limits. Positions use viewport pixels.
const HIT_SCALE=1.08
const KILL_SCALE=1.07
const BURST_SCALE=1.75
const SAW_SCALE=1.87
const SAW_JET=[4,8]
const LENS_INTERVAL=50
const CENTER_CHANCE=.34
const HARD_CENTER_CHANCE=.62
const LENS_TILT=.62
const CENTRAL_LIFE=Vector2i(74,114)
const OUTER_LIFE=Vector2i(106,202)
const MAIN_SIZE=Vector2(116,151)
const SECONDARY_SIZE=Vector2(55,96)
const CENTRAL_SIZE=Vector2(48,77)
const FORCED_CENTRAL_SIZE=Vector2(70,103)
var option=VALUES[3].duplicate()
var profile=3
var rng=RandomNumberGenerator.new()
var drops=[]
var bits=[]
var stains=[]
var glass=[]
var pools=[[],[],[]]
var peak=[0,0,0,0]
var grime=0
var lens_cd=0
var ground=228
var frames=0
var silhouettes={}
const MASK_LIMIT=192
var masks={}
var pooled=0
var made=0

class Body:
	var pos=Vector2.ZERO
	var v=Vector2.ZERO
	var life=0
	var max_life=0
	var ink=0
	var size=1.0
	var tilt=0.0
	var spin=0.0
	var frame=-1
	var support=-2
	var side=1
	var bounce=0
	var rest=1.0

func preset(n):
	profile=n
	option=VALUES[n].duplicate()
	clear()

func restore(cfg):
	profile=clampi(cfg.get_value("effects","preset",3),0,4)
	for i in option.size():
		option[i]=clampi(cfg.get_value("effects",str(i),option[i]),0,1 if i in [1,6] else 100)

func store_in(cfg):
	cfg.set_value("effects","preset",profile)
	for i in option.size(): cfg.set_value("effects",str(i),option[i])

func clear():
	for pair in [[drops,0],[bits,1],[stains,2]]:
		pools[pair[1]].append_array(pair[0])
		pair[0].clear()
	glass.clear()
	grime=0
	lens_cd=0

func recycle(a,i,k):
	pools[k].append(a[i])
	a[i]=a.back()
	a.pop_back()

func acquire(a,k,pos,v,life):
	if a.size()>=CAPS[k]:
		# Overwrite the most faded of eight samples under pressure.
		var worst=0
		for i in 8:
			var index=rng.randi_range(0,a.size()-1)
			if a[index].life<a[worst].life: worst=index
		recycle(a,worst,k)
	var b
	if pools[k]:
		b=pools[k].pop_back()
		pooled+=1
	else:
		b=Body.new()
		made+=1
	b.pos=pos
	b.v=v
	b.life=life
	b.max_life=life
	b.support=-2
	b.bounce=0
	b.tilt=0
	b.spin=0
	b.rest=1
	a.append(b)
	peak[k]=maxi(peak[k],a.size())
	return b

func spray(pos,dir,amount,force,cone=1.05):
	if not option[0] or not option[4]: return
	var n=ceili(amount*option[0]*option[4]*.0001)
	var angle=dir.angle()
	for i in n:
		var scatter=cone*(.26 if i%4==0 else 1.0)
		var heading=angle+rng.randf_range(-scatter,scatter)
		var v=Vector2.from_angle(heading)*rng.randf_range(force*.23,force)
		v.y-=rng.randf_range(.15,2.4)
		var b=acquire(drops,0,pos+Vector2(rng.randf_range(-3,3),rng.randf_range(-3,3)),v,rng.randi_range(30,66))
		b.ink=rng.randi_range(0,4)
		b.size=3 if i%9==0 else (1 if i%3 else 2)
		if i%7==6:
			b.size=0
			b.life=12
			b.max_life=12

func pool(pos,support,width):
	if not option[3] or not option[0]: return
	var b=acquire(stains,2,pos,Vector2.ZERO,int(option[3]*rng.randf_range(3.2,6.8)))
	b.size=width
	b.ink=rng.randi_range(0,2)
	b.support=support
	b.frame=rng.randi_range(0,5)

func part(pos,frame,v,side,rest,spin):
	var b=acquire(bits,1,pos,v,45+int(option[3]*5.5))
	b.frame=frame
	b.side=side
	b.rest=rest
	b.spin=spin
	return b

func surface(g,b,prev):
	if b.v.y<0: return -2
	var h=g.ground_y-b.rest
	var found=-1 if b.pos.y>=h else -2
	for i in g.platforms.size():
		var a=g.platforms[i]
		var y=a.position.y-b.rest
		if b.pos.x<a.position.x or b.pos.x>a.end.x or y>=h or b.pos.y<y: continue
		var u=g.decks.units.get(i)
		if u and not u.solid: continue
		if prev<=y-(u.delta.y if u else 0)+.1:
			h=y
			found=i
	if found!=-2: b.pos.y=h
	return found

func step_group(g,a,k):
	for i in range(a.size()-1,-1,-1):
		var b=a[i]
		b.life-=1 if (not k or g.zone or g.lab or g.arena or frames%2==0) else 2
		if b.life<=0 or b.pos.x<g.camera_x-110 or absf(b.pos.y-g.camera_y-135)>360:
			recycle(a,i,k)
			continue
		if b.support!=-2:
			if b.support>=0:
				var u=g.decks.units.get(b.support)
				if u:
					if u.solid: b.pos+=u.delta
					elif k==2:
						recycle(a,i,k)
						continue
					else: b.support=-2
			continue
		var prev=b.pos.y
		var chunk=k==1
		b.v.y+=.31 if chunk else (.07 if b.size==0 else .19+.03*b.size)
		b.v.x*=.987 if chunk else (.88 if b.size==0 else .966)
		b.pos+=b.v
		if chunk:
			b.tilt+=b.spin
			if frames%5==0 and b.frame<240 and b.life>b.max_life-32: spray(b.pos,b.v*.2,2,1.3)
		var floor_id=surface(g,b,prev)
		if floor_id==-2: continue
		var at=b.pos+Vector2(0,b.rest)
		if not chunk:
			if b.size>=2 and rng.randf()<.5: pool(at,floor_id,rng.randf_range(4,11))
			recycle(a,i,k)
		elif not b.bounce and b.v.y>3:
			b.bounce=1
			b.v*=Vector2(.58,-.29)
			b.spin*=.48
			if b.frame<240: spray(at,Vector2.UP,5,2)
			if frames%3==0: g.foley("land",.43)
		else:
			b.support=floor_id
			b.v=Vector2.ZERO
			b.spin=0
			if b.frame<240 and b.frame%24 in [20,21]: b.tilt=PI*.5
			else: b.tilt=roundf(b.tilt/(PI*.5))*PI*.5
			var shape=SHAPES[b.frame]
			b.rest=shape[0 if absf(sin(b.tilt))>.5 else 1]*.5
			b.pos.y=at.y-b.rest
			if b.frame<240: pool(at,floor_id,24 if b.rest>6 else 13)

func step(g):
	frames+=1
	if ground!=g.ground_y:
		ground=g.ground_y
		var keep=grime
		clear()
		grime=keep
	lens_cd=maxi(0,lens_cd-1)
	step_group(g,stains,2)
	step_group(g,bits,1)
	step_group(g,drops,0)
	for i in range(glass.size()-1,-1,-1):
		glass[i].age+=1
		if glass[i].age>=glass[i].life: glass.remove_at(i)

func paint_ground(g,cam):
	for b in stains:
		var at=(b.pos-cam).round()
		var w=b.size*minf(1,.45+(b.max_life-b.life)*.055)
		g.draw_texture_rect_region(g.tex.spill,Rect2(at.x-w*.5,at.y-2,w,6+w*.22),Rect2(b.frame*48,0,48,18),Color(1,1,1,minf(.94,b.life/48.0)))
	for b in bits:
		var at=(b.pos-cam).round()
		g.draw_set_transform(at,b.tilt,Vector2(b.side,1))
		g.draw_texture_rect_region(g.tex.remains,Rect2(-48,-48,96,96),Rect2(b.frame%16*96,int(b.frame/16)*96,96,96),Color(1,1,1,minf(1,b.life/28.0)))
	g.draw_set_transform(Vector2.ZERO)

func paint_air(g,cam):
	for b in drops:
		var p=(b.pos-cam).round()
		var c=REDS[b.ink]
		if not b.size:
			g.draw_circle(p,6-b.life*.32,Color(c,b.life*.023))
		else:
			g.draw_line(p,p-b.v*.93,Color(c,minf(1,b.life*.14)),b.size)
			if b.size==3: g.draw_line(p,p-Vector2(1,1),REDS[4],1)


const OFFSETS=preload("res://fragments.gd").ORIGIN
const SHAPES=preload("res://fragments.gd").SIZE
const HEAVY=[3,5,6]
var last_foley=-100
var stains_seen=0

func split(pos,idx,v,side,spin):
	var extent=SHAPES[idx]
	var b=part(pos,idx,v,side,extent[1]*.5,spin)
	b.tilt=0

func scatter(pos,j,dir,force):
	for i in 6:
		var v=Vector2.from_angle(i*TAU/6+rng.randf_range(-.3,.3))*force*.52+dir*force*.54
		v.y-=2
		split(pos+v,j*24+14+i,v,1,rng.randf_range(-.32,.32))
	for i in 5: split(pos,264+rng.randi_range(0,7),Vector2(rng.randf_range(-4,4),rng.randf_range(-7,-1)),1,.18)

func normal_for(cut,side):
	var normal=[Vector2.RIGHT,Vector2.DOWN,Vector2(.8,1),Vector2.DOWN,Vector2(-.36,1),Vector2(.54,1),Vector2.DOWN][cut].normalized()
	normal.x*=side
	return normal

func cut_open(g,pos,j,cut,side,t):
	var normal=normal_for(cut,side)
	for i in 2:
		var idx=j*24+cut*2+i
		var delta=OFFSETS[idx]
		var at=pos+Vector2(delta[0]*side,delta[1])+normal*(i*2-1)*t*5
		g.draw_set_transform(at.round(),t*(i*2-1)*.08,Vector2(side,1))
		g.draw_texture_rect_region(g.tex.remains,Rect2(-48,-48,96,96),Rect2(idx%16*96,int(idx/16)*96,96,96))
	g.draw_set_transform(Vector2.ZERO)

func separate(pos,j,cut,side,dir):
	var normal=normal_for(cut,side)
	for i in 2:
		var sign_side=i*2-1
		var idx=j*24+cut*2+i
		var delta=OFFSETS[idx]
		var start=pos+Vector2(delta[0]*side,delta[1])+normal*sign_side*5
		var v=normal*sign_side*2.35+dir*2.8+Vector2(0,-3.4)
		if cut==6 and not i: v.y-=2
		split(start,idx,v,side,sign_side*side*.108)

func death_style(g):
	if g.style in [6,9,14,17,19,27]: return 2
	if g.style in [10,15,16,23,25]: return 0
	if g.style in [3,20,21,24,28]: return 6
	if g.style in [4,8,11,12,18,22]: return 4
	return 1

func saw_spray(bite,facing,lethal):
	spray(bite,Vector2(-facing,-.6),SAW_JET[int(lethal)],4.2)

func impact(g,m,dmg,source,dir,at,near,cut=-1):
	var dead=m.hp<=0
	var j=m.type
	var weight=1.48 if j in HEAVY else 1.0
	var pos=g.foe_box(m).get_center()
	if at==Vector2.ZERO: at=pos
	var range_px=g.center().distance_to(pos)
	var severity=clampf(dmg*.18+1.15-m.hp/m.max,.5,2.4)
	var energy=clampf(2+severity+absf(g.vel.x)*.18,2,6)
	var amount=HIT_SCALE*weight*(8+severity*6)*(1.0 if near else .65)
	var burst=source=="blast" or (source=="pump" and near)
	var finisher=source=="saw"
	if source=="arc": amount*=.48
	if source=="blade":
		for i in 4: spray(at+Vector2(dir.y,-dir.x)*float(i*4-7),dir.rotated((i-2)*.24),amount*.26,energy,.34)
	else: spray(at,dir,amount,energy,.6)
	if frames-last_foley>=3:
		last_foley=frames
		g.foley("slice" if source=="blade" else "wet",.52)
	if not dead:
		if near and (source=="tooth" or (source=="blade" and dmg>=9)):
			splash(g,dir,false,true)
		return
	if finisher: g.count_event("execution")
	elif burst: g.count_event("burst")
	if range_px<90 and option[0]: grime=mini(3,grime+(2 if burst or finisher else 1))
	var scale=SAW_SCALE if finisher else (BURST_SCALE if burst else (.55 if source=="arc" else KILL_SCALE))
	spray(pos,dir,45*scale*weight,energy*1.35,1.3)
	spray(pos,Vector2.UP,30*scale*weight,energy,2.7)
	if cut<0: cut=death_style(g) if source=="blade" else 1
	var dismember=option[6] and (finisher or burst or source=="blade")
	if not dismember:
		var b=part(pos,j*24+(20 if source=="arc" else 21),dir*2.4+Vector2.UP*1.8,m.dir,8,.135*m.dir)
		b.tilt=PI*.5
	elif burst:
		scatter(pos,j,dir,7)
		g.foley("burst",.9)
	else:
		separate(m.p,j,cut,m.dir,dir)
		g.foley("rip",.74)
	var multi=g.tick-g.last_kill<22
	if finisher or j==6 or (range_px<100 and (burst or cut==6 or multi or (source=="blade" and dmg>=6))):
		splash(g,dir,finisher or j==6,burst or multi or dmg>=6)
	if not finisher:
		if multi: g.notice("MASSACRO",56,10)
		elif burst and source=="pump": g.notice("A BRUCIAPELO",57,10)
		elif dismember and not g.grounded: g.notice("MACELLO AEREO",58,9)
		elif dismember and cut==6: g.notice("TAGLIO NETTO",59,8)

func splash(g,dir,forced=false,violent=false):
	if not option[1] or not option[2] or (lens_cd and not forced): return
	lens_cd=LENS_INTERVAL
	g.foley("lens",.86)
	stains_seen+=1
	var center_hit=forced or rng.randf()<(HARD_CENTER_CHANCE if violent else CENTER_CHANCE)
	var first=(0 if dir.x<0 else 3)+rng.randi_range(0,2)
	var count=5 if forced else (3 if violent else 2)
	for i in count:
		var central=center_hit and i==count-1
		var slot=6 if central else (first+i*5)%6
		# One central splash at most. Reuse an occupied lane before eviction.
		for index in range(glass.size()-1,-1,-1):
			if glass[index].slot==slot: glass.remove_at(index)
		if glass.size()>=CAPS[3]: glass.pop_front()
		var pos=Vector2.ZERO
		var sizes=MAIN_SIZE if i==0 else SECONDARY_SIZE
		var life=OUTER_LIFE
		if central:
			var spread=Vector2(55,36) if forced else Vector2(90,49)
			pos=Vector2(240,136)+Vector2(rng.randf_range(-spread.x,spread.x),rng.randf_range(-spread.y,spread.y))
			life=CENTRAL_LIFE
			sizes=FORCED_CENTRAL_SIZE if forced else CENTRAL_SIZE
		else:
			var inset=rng.randf_range(24,78 if not i else 129)
			pos=Vector2(inset if slot<3 else 480-inset,57+slot%3*72+rng.randf_range(-20,20))
		glass.append({"slot":slot,"pos":pos,"id":rng.randi_range(0,7),
			"life":rng.randi_range(life.x,life.y),"age":0,"size":rng.randf_range(sizes.x,sizes.y),
			"rotation":rng.randf_range(-LENS_TILT,LENS_TILT)+dir.y*.24,
			"slide":rng.randf_range(12,28),"mirror":-1 if rng.randi()%2 else 1})
	peak[3]=maxi(peak[3],glass.size())

func lens(g):
	if not option[1] or not option[2]: return
	for spot in glass:
		var f=spot.age/float(spot.life)
		var p=spot.pos+Vector2(0,spot.slide*f*f+6*f)
		var size=spot.size*(1-.5*pow(maxf(0,1.0-spot.age/6.0),2))
		var central=spot.slot==6
		var opacity=option[2]*.009*(1-smoothstep(.35 if central else .57,1.0,f))
		var dist=p.distance_to(g.center()-Vector2(g.camera_x,g.camera_y))
		opacity*=.68+.32*smoothstep(24,80,dist)
		if g.warning or g.flight: opacity*=.55
		var n=spot.id
		g.draw_set_transform(p.round(),spot.rotation,Vector2(spot.mirror,1))
		g.draw_texture_rect_region(g.tex.lens,Rect2(-Vector2.ONE*size*.5,Vector2.ONE*size),Rect2(n%4*128,int(n/4)*128,128,128),Color(1,1,1,opacity))
		g.draw_set_transform(Vector2.ZERO)
		# The splat rotates on impact, the drips still obey screen gravity.
		for k in 3:
			var start=p+Vector2((k-1)*size*.092,-size*.08).rotated(spot.rotation)
			var end=start+Vector2(k-1,(.19+f*(.36+k*.14))*size)
			g.draw_line(start,end,Color(REDS[1],opacity*.76),2)
			g.draw_circle(end,2,Color(REDS[2],opacity))

# Cache dabs clipped to the actual helmet, weapon and armor silhouette.
func prime(assets):
	# A coverage bit per pixel instead of one uncompressed CPU copy per atlas.
	for key in ["legion","duel","kinetic","cylinder","saw"]:
		var atlas=assets[key]
		var coverage=BitMap.new()
		coverage.create_from_image_alpha(atlas.get_image(),.7)
		silhouettes[atlas]=coverage

func armor(g,atlas,id,cell,amount):
	if amount==0 or not option[0]: return
	var key=id*4+amount
	if not masks.has(key):
		if not silhouettes.has(atlas): return
		if masks.size()>=MASK_LIMIT: masks.erase(masks.keys()[0])
		var src=silhouettes[atlas]
		var patch=Image.create(128,128,false,Image.FORMAT_RGBA8)
		var noise=RandomNumberGenerator.new()
		noise.seed=7838
		for i in 90*amount:
			var x=noise.randi_range(24,118)
			var y=noise.randi_range(31,83)
			for k in (7 if i%7==0 else 2):
				var u=x+k%3
				var v=y+int(k/2)
				if src.get_bit(int(cell.x)+u,int(cell.y)+v) and not (v in range(41,47) and u in range(64,84)):
					patch.set_pixel(u,v,Color(REDS[i%4],.88))
		masks[key]=ImageTexture.create_from_image(patch)
	g.draw_texture(masks[key],Vector2(-64,-84))

