extends RefCounted

const TITLES=["BIFORCAZIONE","FALCIATURA","MONTANTE","PATIBOLO","BRECCIA ROSSA","AVVITAMENTO"]
const STEPS=[48,42,44,47,59,45]
const MAX_FUEL=3
const REACH=63
var fuel=2
var points=0
var cooldown=0
var buffer=0
var target=null
var frame=0
var length=0
var variant=0
var previous=-1
var lethal=false
var facing=1
var start=Vector2.ZERO
var take=Vector2.ZERO
var hand=Vector2.ZERO
var victim=Vector2.ZERO
var saved_move=-1
var repetition=0
var after_parry=false
var after_arc=false
var buffer_actions={}
var lab_variant=-1
var meter=0
var freeze_cut=0
var motor=0
var used=0
var finished=0
var recent=-1

func reset(full):
	target=null
	buffer_actions.clear()
	buffer=0
	frame=0
	cooldown=0
	freeze_cut=0
	if full:
		fuel=2
		points=0
		previous=-1
		recent=-1
		repetition=0

func gain(g,value):
	if g.lab or g.training or fuel>=MAX_FUEL: return
	points+=value
	if points>=5:
		points-=5
		fuel+=1
		g.count_event("refuel")
		g.foley("prime",.55)

func cost(m):
	return 2 if m.type in [3,5,6] else 1

func vulnerable(g,m):
	if g.lab and (g.lab_soft or g.lab_index in range(17,23)): return true
	if m.type==6: return m.hp<=m.max*.28
	if m.type in [3,5]: return m.hp<=5 or (m.hp<=m.max*.72 and (m.stun or m.shock or m.recover))
	return m.hp<=maxf(3,m.max*.43) or m.shock or m.stun or (m.recover and g.chain) or (g.counter and m.follow)

func find_target(g):
	var best=null
	var best_value=9999.0
	for m in g.mobs:
		if m.wait or m.hp<=0 or m.locked or m.p.x<g.camera_x or m.p.x>g.camera_x+480: continue
		var delta=g.foe_box(m).get_center()-g.center()
		if absf(delta.y)>43 or delta.length()>REACH: continue
		if delta.x*g.face< -24 and not g.counter: continue
		var value=delta.length()+(18 if delta.x*g.face<0 else 0)
		if vulnerable(g,m) and fuel>=cost(m): value-=80
		if value<best_value:
			best=m
			best_value=value
	return best

func choose(g,m):
	if g.lab and lab_variant>=0: return lab_variant
	if m.type==4 or not g.grounded or m.juggle: return 5
	if m.type in [3,5,6]: return 4
	var order=[0,1,2,3]
	if after_parry: order=[2,0,1,3]
	elif after_arc or g.keys.down: order=[3,1,0,2]
	elif g.keys.up or g.style in [6,9,14,19]: order=[2,1,3,0]
	elif g.face!=m.dir and g.style in [3,8,12,20,21,28]: order=[1,2,0,3]
	elif absf(g.hero.x-m.p.x)>42: order=[1,0,3,2]
	else: order=order.slice(used%4)+order.slice(0,used%4)
	return order[1] if order[0]==previous else order[0]

func try_start(g):
	cooldown=maxi(0,cooldown-1)
	if g.pressed.saw: buffer=9
	if not buffer: return false
	buffer-=1
	if g.training or g.arena or cooldown or g.pressed.guard or g.pressed.dodge or g.hurt or g.guard or g.dash or g.lockout or not g.can_cancel(): return false
	var m=find_target(g)
	if not fuel:
		g.callout("SERBATOIO VUOTO")
		buffer=0
		return false
	if m==null:
		if not buffer: g.callout("AVVICINATI")
		return false
	lethal=vulnerable(g,m)
	if lethal and fuel<cost(m):
		g.callout("SERVONO 2 UNITA")
		buffer=0
		return false
	buffer=0
	var spend=cost(m) if lethal else 1
	fuel-=spend
	after_arc=m.shock>0
	after_parry=g.counter>0
	target=m
	variant=choose(g,m) if lethal else 1
	length=STEPS[variant] if lethal else 23
	facing=1 if m.p.x>g.hero.x else -1
	if is_equal_approx(m.p.x,g.hero.x): facing=g.face
	g.face=facing
	start=g.hero
	take=m.p
	frame=0
	hand=start
	victim=take
	g.charge=0
	g.swing=0
	g.gun_pose=0
	g.loading=0
	g.queued=0
	g.heavy_queue=0
	g.fire_buffer=0
	g.counter=0
	g.low=false
	g.controls.vibration("saw")
	g.decks.update(g.platforms,g.tick)
	g.foley("start",1)
	g.count_event("fuel_"+str(spend))
	used+=1
	return true

func progress():
	return float(frame)/length

func key():
	return clampi(int(progress()*24),0,23)

func stage(g):
	if freeze_cut:
		freeze_cut-=1
		return
	frame+=1
	var t=progress()
	var join=smoothstep(.02,.31,t)
	var reach=clampf(absf(take.x-start.x)-37,-9,24)
	hand=start+Vector2(facing*reach,clampf(take.y-start.y,-23,18))*join*(1.0-smoothstep(.78,1,t))
	hand.x=clampf(hand.x,g.camera_x+17,g.camera_x+460)
	hand.y=minf(g.ground_y,hand.y)
	victim=take.lerp(hand+Vector2(facing*37,0),join)
	if frame==5: g.foley("idle",.64)
	if frame==int(length*.23): g.foley("rev",.86)
	if frame==int(length*.34):
		g.foley("grind",1)
		if cost(target)>1: g.foley("steel",.8)
		g.controls.vibration("saw")
		freeze_cut=2
	if t>=.33 and t<.75:
		victim.x+=2*sin(2.4*frame)
		var bite=victim-Vector2(0,21)
		var path=[Vector2(0,1),Vector2(facing,0),Vector2(facing,-1),Vector2(facing,.15),Vector2(facing,.45),Vector2(facing,-.6)][variant]
		bite+=path*(t-.55)*59
		g.fluid.spray(bite,Vector2(-facing,-.6),7 if lethal else 3,4.2)
		if frame%4==0:
			g.spark(bite,g.GOLD,4,2.1)
			g.shake=3
		if frame%9==0: g.foley("wet",.57)
	if frame==ceili(length*.75):
		g.shake=7
		freeze_cut=3 if lethal else 1
		g.foley("brake",.92)
		if lethal:
			target.p=victim
			target.dir=-facing
			g.kill_mob(target,target.hp,"saw",Vector2(facing,-.4),victim-Vector2(0,21),true,variant)
			previous=variant
			finished+=1
			repetition=repetition+1 if recent==variant else 0
			recent=variant
			g.notice("VERDETTO" if after_parry else ("CORTO CIRCUITO" if after_arc else TITLES[variant]),70+variant,21 if after_parry or after_arc else 14)
			if not repetition and not g.lab: g.score+=160
			g.count_event("cut"+str(variant))
		else:
			g.stun(target,26)
			g.kill_mob(target,minf(target.hp-1,4.0),"tooth",Vector2(facing,0),victim-Vector2(0,18),true)
			g.callout("GUARDIA APERTA")
			g.count_event("saw_strike")
	if frame>=length-8:
		for action in ["dodge","guard","jump","blade","heavy","fire"]:
			if g.pressed[action]:
				buffer_actions[action]=true
				if action in ["dodge","jump","blade","heavy"]: g.key_buffer[action]=g.axis()
	if frame>=length:
		g.inv=maxi(g.inv,12 if lethal else 5)
		g.saw_safe=12 if lethal else 5
		g.pending.merge(buffer_actions,true)
		buffer_actions.clear()
		cooldown=52 if lethal else 18
		target=null
		frame=0

