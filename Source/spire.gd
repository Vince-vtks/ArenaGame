extends RefCounted

const Decks=preload("res://decks.gd")
const RISE=208
const ROUTES=[
	["PRESA", "02", "14"],
	["INDUZIONE", "47", "320"],
	["RELE", "51", "248"],
	["TURBINE", "742", "530"],
	["DINAMO", "890", "154"],
	["CORONA", "793", "64"]
]
# Firing balconies, a shifting bridge and two ways up. Heights are relative
# to the checkpoint. Each row moves the safe lane to a different column.
# left / right height, bridge x / height, displacement, flank, family, period.
const MAP=[
	[64,115,153,67, 67, -40, 1, Decks.PHASE, 216],
	[120,62,171,56,-48, -76, 0, Decks.GRID, 180],
	[95,128,168,61, 58,   0, 1, Decks.GRID, 166],
	[126,88,149,61,  0, -89, 0, Decks.PHASE, 158],
	[84,126,180,52,-43, -66, 1, Decks.PHASE, 146],
	[120,108,149,57, 55, -34, 0, Decks.GRID, 150]
]

static func prepare(g):
	var row=MAP[g.sector]
	g.ground_y=g.FLOOR_Y-g.sector*RISE
	g.platforms.clear()
	g.decks.clear()
	g.items.clear()
	g.shots.clear()
	g.mobs.clear()
	g.zone=1
	g.wave=0
	g.delay=50
	var floor_y=g.ground_y
	g.ledge(22,floor_y-row[0],110)
	g.ledge(348,floor_y-row[1],110)
	g.ledge(row[2],floor_y-row[3],108)
	g.decks.install(g.platforms,2,Decks.LIFT,Vector2(row[4],row[5]),row[8])
	var x=340 if row[6] else 20
	var height=51 if row[row[6]]>=100 else 37
	g.ledge(x,floor_y-height,120)
	g.decks.install(g.platforms,3,row[7],Vector2.ZERO,row[8],0,int(row[8]*.64))
	var top_x=44 if row[0]<row[1] else 316
	g.ledge(top_x,floor_y-151,114,4 if g.sector in [1,3,5] else 1)
	if g.sector in [2,4,5]:
		g.ledge(182,floor_y-158,116)
		g.decks.install(g.platforms,5,Decks.GRID if row[7]==Decks.PHASE else Decks.PHASE,Vector2.ZERO,176,77,112)
	# Align all deck states to the current world step before the first draw.
	g.decks.update(g.platforms,g.tick)
	g.count_event("floor_"+str(g.sector))

static func wave_start(g):
	g.wave+=1
	var batch=ROUTES[g.sector][g.wave]
	var left=(g.sector+g.wave)%2
	var far=401 if g.hero.x<240 else 79
	for i in batch.length():
		var kind=int(batch[i])
		var pos=Vector2(far if i%2==0 else 480-far,g.ground_y)
		if kind>=7 or kind==2:
			var a=g.platforms[left]
			pos=Vector2(a.get_center().x,a.position.y)
			left=1-left
		elif kind==4:
			pos=Vector2(225 if g.wave==1 else far,g.ground_y-92)
		elif absf(pos.x-g.hero.x)<64:
			pos.x=240 if absf(g.hero.x-240)>95 else far
		g.spawn(pos.x,pos.y,kind,24+i*11)
	g.sound("alarm",.6)

static func advance(g):
	var open=g.zone==2
	var base=g.ground_y-g.FLOOR_Y
	var dest=clampf(g.hero.y-145,base-(RISE if open else 15),base)
	g.camera_y=move_toward(g.camera_y,dest,8)
	if open:
		if g.hero.y<=g.ground_y-RISE:
			g.sector+=1
			prepare(g)
			g.sound("jet")
		return
	if g.delay:
		g.delay-=1
		return
	if g.mobs or g.warning or g.flight: return
	if g.wave<ROUTES[g.sector].size()-1:
		wave_start(g)
		return
	g.shots.clear()
	g.score+=1500
	g.give_shell(1,"PIANO")
	g.saw.gain(g,2)
	if g.sector==ROUTES.size()-1:
		g.boss={"p":Vector2(240,g.ground_y-112)}
		g.cleared=100
		g.blast(g.boss.p,true)
		g.score+=3000+200*g.hp
		g.save()
	else:
		g.zone=2
		if g.platforms.size()<6: g.ledge(174,g.ground_y-133,132)
		g.sound("take")

static func backdrop(g,cam):
	# A pair of guide rails and a counter-moving chain against the foundry.
	g.draw_rect(Rect2(0,0,480,270),Color(.02,.07,.17,.26))
	for i in range(-1,3):
		var y=i*RISE-posmod(int(cam.y),RISE)
		g.draw_texture(g.tex.reactor,Vector2(132,y))
		var core=Vector2(240,y+102)
		var turn=g.tick*.031
		var tint=Color("4ec7c0") if g.zone==2 else Color("8c5665")
		for spoke in 3:
			var start=turn+spoke*TAU/3
			g.draw_arc(core,32,start,start+1.29,11,tint,2)
	for side in [0,1]:
		var x=14+side*452
		g.draw_line(Vector2(x,0),Vector2(x,270),g.INK,19)
		for offset in [-7,6]:
			g.draw_line(Vector2(x+offset,0),Vector2(x+offset,270),Color("754a66"),2)
		for j in 11:
			var y=j*30-posmod(int(cam.y*.74),30)
			g.draw_line(Vector2(x-5,y),Vector2(x+5,y+14),Color("443355"),3)
			g.draw_circle(Vector2(x,y),2,g.GOLD)
		for j in 6:
			var y=j*62-posmod(int(cam.y*.44)+int(g.tick*.55),62)
			g.draw_line(Vector2(x,y),Vector2(x,y+15),g.ICE,2)
	var y=g.ground_y-RISE-cam.y
	if g.zone==2:
		for j in 3:
			var pos=Vector2(240,y+42-j*11+posmod(int(-g.tick/2.0),11))
			g.draw_polyline(PackedVector2Array([pos+Vector2(-10,6),pos,pos+Vector2(10,6)]),g.ICE,2)
		g.draw_dashed_line(Vector2(15,y),Vector2(465,y),Color(g.ICE,.6),1,6)
		for side in [0,1]: g.label("0%d"%(g.sector+2),37+side*392,y-15,g.ICE)
	else:
		for i in 12:
			var x=20+i*38
			g.draw_line(Vector2(x,y+13),Vector2(x+15,y+13),Color("95414c"),2)

