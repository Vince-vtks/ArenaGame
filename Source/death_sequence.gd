extends RefCounted

# One timeline at the game's fixed 60 Hz. All artwork is in viewport pixels.
enum Phase { INACTIVE, BURST, FLOW, STAMP, HOLD, EXIT }
const FLOW_AT=5
const IMPACT_AT=15
const HOLD_AT=21
const FADE_FRAMES=9
const RESPAWN_FRAMES=54
const FINAL_FRAMES=78
const ANGLE=-.088
const STREAMS=32
const JETS=9
const SPRAY=36
const FRAGMENTS=18
const WIDTH=480
const HEIGHT=270
const PIVOT=Vector2(WIDTH/2,HEIGHT/2)
const INK=Color("130516")
const RUBY=Color("ae001e")
const LIGHT=Color("ff4937")
const Art=preload("res://death_letters.gd")

var phase=Phase.INACTIVE
var age=0
var duration=0
var pause_after=false
var streams=[]
var plates=[]
var flecks=[]
var random=RandomNumberGenerator.new()
var lettering:Texture2D
var metal=[]
var flow_alpha=0.0
var origin=Vector2.ZERO

func prime():
	lettering=Art.word()
	metal=Art.armor()

func reset():
	phase=Phase.INACTIVE
	age=0
	duration=0
	pause_after=false
	streams.clear()
	plates.clear()
	flecks.clear()
	flow_alpha=0.0

func start(g):
	if phase!=Phase.INACTIVE: return
	phase=Phase.BURST
	duration=FINAL_FRAMES if g.lives<=0 else RESPAWN_FRAMES
	origin=g.center()
	var blood=g.fluid
	blood.clear()
	blood.ground=g.ground_y
	g.particles.clear()
	g.blast(origin,true)
	g.shake=10
	g.foley("steel",.74)
	if blood.option[0]:
		g.foley("burst",1.24)
		for j in JETS:
			var dir=Vector2.from_angle(TAU*j/JETS+random.randf_range(-.22,.22))
			blood.spray(origin,dir,SPRAY,random.randf_range(7.5,13.2),.36)
		# Give even the very first frame a readable silhouette.
		for drop in blood.drops: drop.pos+=drop.v*random.randf_range(.4,2.1)
		if blood.option[6]:
			for i in FRAGMENTS:
				var v=Vector2.from_angle(i*2.4)*random.randf_range(2.4,7.8)
				v.y-=4.6
				blood.split(origin,264+i%8,v,1,random.randf_range(-.42,.42))
		if blood.option[1] and blood.option[2]:
			flow_alpha=blood.option[2]*.01
			seed_flow()
	# The helmet, knee guards and ceramic plates remain visible with gore off.
	for i in 9:
		var v=Vector2.from_angle(PI*(1.07+i*.105))*random.randf_range(5.5,9.2)
		if i==4: v=Vector2(-g.hurt_side*2.35,-10.0)
		var part=0 if i==4 else (1+i%3)
		plates.append({"at":origin+v*1.35,"v":v,"angle":0.0,"spin":random.randf_range(.17,.48)*signf(v.x),"id":part})
	g.count_event("death_sequence")

func seed_flow():
	for i in STREAMS:
		var depth=random.randf_range(40,143)
		if i%6==2: depth=random.randf_range(184,254)
		streams.append({"x":(i+random.randf_range(.18,.82))*WIDTH/STREAMS,
			"w":random.randf_range(3.0,12.0),"depth":depth,
			"speed":random.randf_range(.65,1.52),"delay":random.randi_range(0,7),
			"tilt":random.randf_range(-4,4)})
	for i in 125:
		var p=Vector2.from_angle(random.randf()*TAU)*random.randf_range(.79,1.3)
		flecks.append([p*Vector2(161,60),random.randf_range(.6,2.7),random.randf()])

func advance(g):
	if phase==Phase.INACTIVE: return
	age+=1
	if age==duration:
		var pause=pause_after
		g.fluid.clear()
		g.particles.clear()
		g.shake=0
		g.flash=0
		reset()
		if g.lives<=0:
			g.menu("over")
		else:
			g.hp=7
			g.inv=145
			g.charges=maxi(1,g.charges)
			g.hurt=0
			if pause: g.menu("pause")
		return
	if age==FLOW_AT: phase=Phase.FLOW
	if age==IMPACT_AT:
		phase=Phase.STAMP
		g.sound("smash",.92)
		if flow_alpha: g.foley("lens",.82)
	if age==HOLD_AT: phase=Phase.HOLD
	if age==duration-FADE_FRAMES: phase=Phase.EXIT
	g.shake=maxi(g.shake-1,0)
	g.age_particles()
	g.fluid.step(g)
	if phase==Phase.EXIT:
		# Shorten lifetimes to use the renderer's own fade ramp on the way out.
		var alpha=exit_alpha()
		for b in g.fluid.bits: b.life=mini(b.life,ceili(28*alpha))
		for b in g.fluid.stains: b.life=mini(b.life,ceili(48*alpha))
		for b in g.fluid.drops: b.life=mini(b.life,ceili(7*alpha))
	for p in plates:
		p.v.y+=.39
		p.at+=p.v
		p.angle+=p.spin
		if p.at.y>g.ground_y-4:
			p.at.y=g.ground_y-4
			p.v*=Vector2(.6,-.32)
			p.spin*=.48

func exit_alpha():
	return 1.0-smoothstep(duration-FADE_FRAMES,duration,age)

func paint_debris(g,cam):
	var flash=1.0-smoothstep(0,7,age)
	if flash:
		var at=origin-cam
		g.glow(at,130,Color(1,.17,.08,flash))
		g.draw_arc(at,17+age*7,0,TAU,32,Color(1,.85,.66,flash),2)
		for j in 17:
			var dir=Vector2.from_angle(j*2.4)
			var length=19+j%6*4+age*6
			g.draw_line(at+dir*length*.53,at+dir*length,Color(1,.45,.26,flash),1)
		g.draw_circle(at,10*flash,Color(1,.85,.64,flash))
	for p in plates:
		g.draw_set_transform((p.at-cam).round(),p.angle)
		g.draw_texture(metal[p.id],-metal[p.id].get_size()*.5,Color(Color.WHITE,exit_alpha()))
	g.draw_set_transform(Vector2.ZERO)

func reach(r,time):
	var t=maxf(0,(time-r.delay)*r.speed)
	return r.depth*(1.0-exp(-t*.043))*(.53+.47*smoothstep(0,18,t))

func paint_flow(g,time,opacity):
	# A continuous meniscus, with a different gravity-fed rivulet in each lane.
	var strength=opacity*flow_alpha
	var edge=PackedFloat32Array()
	edge.resize(WIDTH)
	var base=1.0-exp(-time*.095)
	for x in WIDTH:
		edge[x]=base*(36+11*sin(x*.047)+6*cos(x*.119)+4*sin(.26*x))
	for r in streams:
		var h=reach(r,time)
		var cx=r.x+r.tilt*h/r.depth
		for x in range(maxi(0,int(cx-r.w*2)),mini(WIDTH,int(cx+r.w*2)+1)):
			var d=absf(x-cx)/r.w
			var shape=1.0/(1.0+2.6*d*d*d*d)
			edge[x]=maxf(edge[x],base*14+h*shape)
	for x in WIDTH:
		var bottom=roundf(edge[x])
		if bottom<1: continue
		var vein=.5+.5*sin(.077*x+cos(x*.22))
		var top=bottom*(.51+vein*.26)
		g.draw_line(Vector2(x,0),Vector2(x,bottom),Color(.37+.14*vein,0,.065,strength))
		g.draw_line(Vector2(x,0),Vector2(x,top),Color(.11,0,.044,strength*.79))
		# Connect steep sides of the liquid edge without gaps between pixels.
		var rim=bottom-2-vein*2
		if x>0: rim=minf(rim,edge[x-1])
		g.draw_line(Vector2(x,bottom),Vector2(x,maxf(0,rim)),Color(.86,.018,.104,strength*.8))
	for r in streams:
		var h=reach(r,time)
		if h<16: continue
		var end=Vector2(r.x+r.tilt*h/r.depth,base*14+h)
		if end.y<edge[clampi(roundi(end.x),0,WIDTH-1)]-2: continue
		var radius=r.w*.36
		g.draw_circle(end,radius,Color(RUBY,strength))
		g.draw_line(end+Vector2(-radius*.6,-5),end+Vector2(-radius*.6,0),Color(LIGHT,strength*.62))
		g.draw_circle(end+Vector2(-radius*.4,-1),1.0,Color(1,.53,.42,strength*.75))
		if h>90:
			var fall=fposmod((time-r.delay)*r.speed,23.0)
			g.draw_circle(end+Vector2(0,fall*fall*.12),radius*.64,Color(RUBY,strength))

func paint(g):
	var fade=exit_alpha()
	var opacity=fade if g.lives else 1.0
	var dark=.74*smoothstep(3,IMPACT_AT+4,age)*opacity
	if not g.lives: dark+=.26*(1.0-fade)
	g.draw_rect(Rect2(0,0,WIDTH,HEIGHT),Color(.033,.007,.048,dark))
	if flow_alpha and age>FLOW_AT: paint_flow(g,age-FLOW_AT,fade)
	if age<IMPACT_AT: return
	var t=age-IMPACT_AT
	var zoom=1.0+.39*(1.0-smoothstep(0,4,t))-.055*maxf(0,1.0-absf(t-4.0)/3.0)
	var bounce=Vector2(2 if t%2 else -2,-1 if t%3 else 3)*maxf(0,1-t*.16)*g.fluid.option[5]*.01
	g.draw_set_transform(PIVOT+bounce,ANGLE,Vector2.ONE*zoom)
	if flow_alpha:
		for dot in flecks:
			var p=dot[0]*(.7+.3*smoothstep(0,6+dot[2]*6,t))
			g.draw_line(p,p*(1+.07*dot[2]),Color(RUBY.lerp(LIGHT,dot[2]*.72),fade*flow_alpha),dot[1])
	var at=-Art.CENTER
	g.draw_texture(lettering,at+Vector2(2,5),Color(INK,fade))
	if flow_alpha:
		for tip in Art.TIPS:
			var p=at+Vector2(tip[0],tip[1])
			var end=p+Vector2(0,tip[2]*smoothstep(3,tip[3],t))
			g.draw_line(p,end+Vector2(0,1),Color(INK,fade),4)
			g.draw_line(p,end,Color(RUBY,fade),2)
			g.draw_circle(end,1.8,Color(Color("d40d25"),fade))
			g.draw_line(p+Vector2(-.5,0),end-Vector2(.5,0),Color(LIGHT,fade*.52))
	g.draw_texture(lettering,at,Color(1.0+.58*maxf(0,1-t*.25),1,1,fade))
	g.draw_set_transform(Vector2.ZERO)
