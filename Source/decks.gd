extends RefCounted

enum { STATIC, PHASE, LIFT, GRID }
const SLOW=0.64
const CAUTION=31
var units={}
var standing=-1

func clear():
	units.clear()
	standing=-1

func install(rects,index,kind,travel=Vector2.ZERO,period=180,offset=0,on=112):
	units[index]={"kind":kind,"start":rects[index].position,"period":period,
		"offset":offset,"on":on,"travel":travel,"solid":true,"hot":false,
		"warn":false,"delta":Vector2.ZERO,"phase":0}

func update(rects,tick):
	for i in units:
		var u=units[i]
		var phase=posmod(tick+u.offset,u.period)
		u.phase=phase
		u.warn=phase<u.on and phase>=u.on-CAUTION
		u.solid=u.kind!=PHASE or phase<u.on
		u.hot=u.kind==GRID and phase>=u.on
		if u.kind==LIFT:
			var dest=u.start+u.travel*(.5-.5*cos(TAU*phase/u.period))
			u.delta=dest-rects[i].position
			rects[i].position=dest

func support():
	return units.get(standing)

func landing(rects,feet,old_y,floor_y,pass_through):
	var prior=standing
	standing=-1
	if pass_through: return floor_y
	for i in rects.size():
		var a=rects[i]
		if feet.x<=a.position.x-6 or feet.x>=a.end.x+6: continue
		var u=units.get(i)
		if u and not u.solid: continue
		var prev_y=a.position.y
		if u and i!=prior: prev_y-=u.delta.y
		if old_y<=prev_y+.001 and feet.y>=a.position.y and a.position.y<floor_y:
			floor_y=a.position.y
			standing=i
	return floor_y

func render(g,rects,deck,cam):
	for i in rects.size():
		var a=rects[i]
		var p=a.position-cam
		var w=a.size.x
		if p.x>480 or p.x+w<0 or p.y< -26 or p.y>260: continue
		var u=units.get(i)
		var c=g.GOLD
		if u:
			if u.kind==LIFT:
				c=g.ICE
				for x in [9,w-9]:
					var anchor=u.start+Vector2(x,6)-cam
					g.draw_dashed_line(anchor,anchor+u.travel,Color(c,.46),1,4)
					g.draw_circle(anchor+u.travel,3,c)
			elif u.kind==PHASE:
				c=Color("df98ff")
				if not u.solid:
					g.draw_dashed_line(p,p+Vector2(w,0),Color(c,.46),1,5)
					for x in [0,w]: g.draw_arc(p+Vector2(x,0),3,0,TAU,4,c,1)
					continue
			else: c=Color("ff9149") if u.hot else g.GOLD
		var tint=Color.WHITE
		if u and u.kind!=LIFT and u.warn: tint=Color(c,.76+.21*cos(u.phase*.55))
		g.draw_texture_rect_region(deck,Rect2(p,Vector2(w,28)),Rect2(0,58,w,28),tint)
		for x in [3,w-5]: g.glow(p+Vector2(x,0),12,Color(c,.65))
		if not u: continue
		g.draw_line(p,p+Vector2(w,0),c,2)
		if u.kind==GRID and u.hot:
			for j in 2:
				var arc=PackedVector2Array()
				for x in range(0,int(w)+1,5):
					arc.append(p+Vector2(x,-2-posmod(x*7+g.tick*3+j*5,9)))
				g.draw_polyline(arc,c if j else Color.WHITE,1)
		for x in range(12,int(w)-5,20):
			var q=p+Vector2(x,7)
			if u.kind==LIFT:
				for side in [-1,1]:
					g.draw_line(q+Vector2(side*3,2),q-Vector2(0,2),c,2)
			elif u.kind==PHASE: g.draw_arc(q,3,0,TAU,4,c,2)
			else: g.draw_polyline(PackedVector2Array([q+Vector2(2,-4),q+Vector2(-2,0),q+Vector2(2,0),q+Vector2(-2,4)]),c,2)
		if u.kind!=LIFT and u.warn:
			var length=w*(u.on-u.phase)/CAUTION
			g.draw_line(p+Vector2(0,-3),p+Vector2(length,-3),Color.WHITE,2)
