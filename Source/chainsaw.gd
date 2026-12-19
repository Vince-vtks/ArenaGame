extends RefCounted

const TITLES=["BIFORCAZIONE","FALCIATURA","MONTANTE","PATIBOLO","BRECCIA ROSSA","AVVITAMENTO"]
const STEPS=[48,42,44,47,59,45]
const MAX_FUEL=3
const REACH=63
const OPENING_DAMAGE={3:6,5:6,6:5}
const BOSS_DAMAGE=6
const CHARGE=100
const REFILL={"blade":20,"heavy":25,"pump":30,"arc":35,"blast":25,"return":20}
const FILL_TICKS=5
const FLASH_TICKS=12

# An attack owns its credit. Its pellets, swings and area contacts all
# share this instance. Even at full capacity, a hit retires the credit.
class Credit:
	var amount:int
	func _init(value:int):
		amount=value

var fuel=MAX_FUEL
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
var boss_contact=false
var repetition=0
var after_parry=false
var after_arc=false
var buffer_actions={}
var lab_variant=-1
var meter=0.0
var fill_ticks=0
var flash_ticks=0
var freeze_cut=0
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
		fuel=MAX_FUEL
		points=0
	meter=float(points)/CHARGE
	fill_ticks=0
	flash_ticks=0
	previous=-1
	recent=-1
	repetition=0

func attack(kind):
	return Credit.new(REFILL[kind])

func credit_hit(g,credit):
	if credit==null or credit.amount<=0: return
	var amount=credit.amount
	credit.amount=0
	if fuel>=MAX_FUEL: return
	points+=amount
	if points>=CHARGE:
		fuel+=1
		points=points-CHARGE if fuel<MAX_FUEL else 0
		flash_ticks=FLASH_TICKS
		meter=0.0
		g.count_event("refuel")
		g.foley("prime",.55)
	fill_ticks=FILL_TICKS if points else 0

func advance_hud():
	if fill_ticks>0:
		meter+=(float(points)/CHARGE-meter)/fill_ticks
		fill_ticks-=1
	if flash_ticks>0: flash_ticks-=1

func fullness(i):
	return 1.0 if i<fuel else (meter if i==fuel else 0.0)

func draw_hud(g):
	g.panel(7,49,121,15,g.INK)
	g.draw_set_transform(Vector2(10,52),0,Vector2(6.0/7,1))
	g.label("MOTOSEGA",0,0,g.GOLD if not cooldown else Color.GRAY)
	g.draw_set_transform(Vector2.ZERO)
	for i in MAX_FUEL:
		var x=62+i*18
		var amount=fullness(i)
		# Fractional coverage of the edge row also shows small gains.
		for row in 7:
			var coverage=clampf(amount*7-row,0,1)
			var color=Color(g.RED,.16+.84*coverage)
			g.draw_line(Vector2(x,59-row),Vector2(x+12,59-row),color)
			if row==5:
				g.draw_line(Vector2(x+2,54),Vector2(x+10,54),Color(g.GOLD,.13+.87*coverage))
		if flash_ticks and i==fuel-1:
			var t=float(flash_ticks)/FLASH_TICKS
			g.glow(Vector2(x+6,56),11,Color(g.GOLD,t*.72))
			g.draw_line(Vector2(x,53),Vector2(x+12,53),Color(Color.WHITE,t))
	if cooldown: g.draw_line(Vector2(60,62),Vector2(60+56*cooldown/52.0,62),g.ICE,2)

func vulnerable(g,m):
	if g.lab and (g.lab_soft or g.lab_index in range(17,23)): return true
	if not OPENING_DAMAGE.has(m.type): return true
	if m.type==6: return m.hp<=m.max*.28
	return m.hp<=OPENING_DAMAGE[m.type] or (m.hp<=m.max*.72 and (m.stun or m.shock or m.recover))

func find_target(g):
	if g.arena:
		if g.cleared or not g.boss or g.boss.hp<=0: return null
		var gap=g.boss.p-g.center()
		if gap.x*g.face< -24: return null
		# Same hull as sword contact, measured from the front of the saw.
		var edge=(gap.abs()-Vector2(51,39)).max(Vector2.ZERO)
		return g.boss if edge.length()<=REACH and edge.y<=43 else null
	var best=null
	var best_value=9999.0
	for m in g.mobs:
		if m.wait or m.hp<=0 or m.locked or m.p.x<g.camera_x or m.p.x>g.camera_x+480: continue
		var delta=g.foe_box(m).get_center()-g.center()
		if absf(delta.y)>43 or delta.length()>REACH: continue
		if delta.x*g.face< -24 and not g.counter: continue
		var value=delta.length()+(18 if delta.x*g.face<0 else 0)
		if vulnerable(g,m): value-=80
		if m.shock or m.stun: value-=35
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
	if g.training or cooldown or g.pressed.guard or g.pressed.dodge or g.hurt or g.guard or g.dash or g.lockout or not g.can_cancel(): return false
	var m=find_target(g)
	if not fuel:
		g.callout("SERBATOIO VUOTO")
		buffer=0
		return false
	if m==null:
		if not buffer: g.callout("AVVICINATI")
		return false
	boss_contact=g.arena
	lethal=not boss_contact and vulnerable(g,m)
	buffer=0
	fuel-=1
	flash_ticks=0
	after_arc=not boss_contact and m.shock>0
	after_parry=g.counter>0
	target=m
	variant=choose(g,m) if lethal else 1
	length=STEPS[variant] if lethal else 23
	facing=1 if m.p.x>g.hero.x else -1
	if is_equal_approx(m.p.x,g.hero.x): facing=g.face
	g.face=facing
	start=g.hero
	take=m.p
	if boss_contact:
		take.x-=facing*minf(47,absf(take.x-start.x)*.5)
		take.y=clampf(start.y,m.p.y-18,m.p.y+60)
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
	g.count_event("fuel_1")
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
		if boss_contact or OPENING_DAMAGE.has(target.type): g.foley("steel",.8)
		g.controls.vibration("saw")
		freeze_cut=2
	if t>=.33 and t<.75:
		victim.x+=2*sin(2.4*frame)
		var bite=victim-Vector2(0,21)
		var path=[Vector2(0,1),Vector2(facing,0),Vector2(facing,-1),Vector2(facing,.15),Vector2(facing,.45),Vector2(facing,-.6)][variant]
		bite+=path*(t-.55)*59
		g.fluid.saw_spray(bite,facing,lethal)
		if frame%4==0:
			g.spark(bite,g.GOLD,4,2.1)
			g.shake=3
		if frame%9==0: g.foley("wet",.57)
	if frame==ceili(length*.75):
		g.shake=7
		freeze_cut=3 if lethal else 1
		g.foley("brake",.92)
		if boss_contact:
			g.hurt_boss(BOSS_DAMAGE)
			g.count_event("saw_boss")
		elif lethal:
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
			g.kill_mob(target,OPENING_DAMAGE[target.type],"tooth",Vector2(facing,0),victim-Vector2(0,18),true)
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

