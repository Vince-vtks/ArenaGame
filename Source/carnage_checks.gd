extends RefCounted

func checks(g):
	g.lab=false
	g.stage=0
	g.difficulty=1
	g.sandbox_case()
	var s=g.saw
	var fx=g.fluid
	g.verify("Carnage" in ProjectSettings.get_setting("application/config/name") and g.controls.path=="user://comandi-carnage-develop.cfg" and g.PROFILE_PATH=="user://profilo-carnage-develop.cfg","separate profile namespace")
	g.verify(g.controls.kb.saw==KEY_V and g.controls.pad.saw==JOY_BUTTON_DPAD_LEFT,"saw defaults")
	for device in [true,false]:
		var binding=g.controls.pad if device else g.controls.kb
		var previous=binding.saw
		var key=binding.guard
		g.controls.assign(device,"saw",key)
		g.verify(binding.saw==key and binding.guard==previous,"swap saw "+str(device))
		g.controls.assign(device,"saw",previous)
	for q in 4:
		fx.preset(q)
		var cfg=ConfigFile.new()
		fx.store_in(cfg)
		var saved=cfg.save("user://fx_test.cfg")==OK
		var restored=preload("res://blood.gd").new()
		cfg=ConfigFile.new()
		cfg.load("user://fx_test.cfg")
		restored.restore(cfg)
		g.verify(saved and restored.option==fx.option and restored.profile==q,"serialized preset "+str(q))
		fx.spray(g.hero,Vector2.LEFT,90,3)
		fx.splash(g,Vector2.LEFT,true)
		g.verify((not fx.drops and not fx.glass) if q==0 else (fx.drops.size()>0 and fx.glass.size()>0),"blood scaling "+str(q))
	DirAccess.remove_absolute(ProjectSettings.globalize_path("user://fx_test.cfg"))
	for j in 10:
		for cut in 7:
			g.sandbox_case()
			g.spawn(225,228,j)
			g.kill_mob(g.mobs[0],100,"blade",Vector2.UP,Vector2.ZERO,true,cut)
			g.verify(not g.mobs and fx.bits.size()==2 and fx.bits[0].frame==j*24+cut*2 and fx.bits[0].v!=fx.bits[1].v,"split %d %d"%[j,cut])
		g.sandbox_case()
		g.spawn(232,228,j)
		g.kill_mob(g.mobs[0],100)
		g.verify(fx.bits.size()==11,"blast breakup "+str(j))
	for level in g.LEVELS.size():
		for gun in 2:
			for j in 10:
				g.sandbox_case()
				g.difficulty=level
				g.weapon=gun
				g.spawn(225,228,j)
				var victim=g.mobs[0]
				victim.hp=1
				g.verify(s.fuel==3 and not s.points,"full start %d %d %d"%[level,gun,j])
				g.pressed.saw=true
				var ok=s.try_start(g)
				var steps=0
				while s.target and steps<70:
					g.run_saw()
					steps+=1
				g.verify(ok and g.mobs.is_empty() and s.fuel==2 and not s.points and s.cooldown==52 and steps in range(42,66) and fx.glass and g.saw_safe==12,"execution %d %d %d"%[level,gun,j])
	g.sandbox_case()
	g.difficulty=1
	g.spawn(230,228,0)
	var unit=g.mobs.front()
	g.pressed.saw=true
	s.fuel=0
	g.verify(not s.try_start(g) and s.fuel==0 and unit.hp==6,"no fuel")
	for i in 5: s.credit_hit(g,s.attack("blade"))
	g.verify(s.fuel==1 and not s.points,"one charge from five hits")
	g.verify(s.try_start(g) and s.lethal,"one charge on intact Razor")
	while s.target: g.run_saw()
	g.verify(not g.mobs and s.fuel==0 and s.points==0 and not s.try_start(g),"no self recharge")
	resource_checks(g)
	g.sandbox_case()
	g.spawn(204,228,0)
	g.spawn(236,228,2)
	g.mobs.back().shock=34
	g.verify(s.find_target(g)==g.mobs.back(),"prioritize incapacitated target")
	g.mobs.back().locked=true
	g.verify(s.find_target(g)==g.mobs.front(),"locked shooter cannot be selected")
	g.sandbox_case()
	g.spawn(220,228,0)
	g.perfect(g.mobs[0])
	g.freeze=0
	g.pressed.saw=true
	g.verify(s.try_start(g) and s.after_parry and s.lethal,"riposte execution")
	g.sandbox_case()
	g.weapon=1
	g.spawn(233,228,1)
	g.shoot()
	for i in 4: g.update_shots()
	g.pressed.saw=true
	g.verify(s.try_start(g) and s.after_arc and s.lethal,"revolver to saw")
	g.sandbox_case()
	g.weapon=0
	g.spawn(220,228,1)
	var before=g.stats.get("burst",0)
	g.shoot()
	for i in 12: g.update_shots()
	g.verify(g.stats.get("burst",0)==before+1 and fx.bits.size()==11 and fx.glass,"single close shotgun explosion")
	g.sandbox_case()
	g.spawn(297,228,1)
	g.mobs[0].hp=.05
	g.shoot()
	for i in 12: g.update_shots()
	g.verify(not g.mobs and fx.bits.size()==1 and not fx.glass,"distant pellet leaves body")
	for family in [1,2,3]:
		g.sandbox_case()
		g.ledge(100,160,169)
		g.hero.y=160
		g.decks.install(g.platforms,0,family,Vector2(12,21))
		g.tick=111
		g.decks.update(g.platforms,g.tick)
		g.hero.y=g.platforms[0].position.y
		g.spawn(222,g.hero.y,0)
		g.mobs.front().hp=1
		g.spawn(412,120,7)
		var shooter=g.mobs.back()
		shooter.wind=2
		shooter.total=32
		g.dispatch_lasers()
		var lock=g.warning
		g.bullet(g.center()-Vector2(29,0),Vector2.RIGHT,23,0,10)
		var original=g.shots.front().p
		g.pressed.saw=true
		var ok=s.try_start(g)
		var base=g.platforms[0]
		while s.target:
			if s.frame==s.length-3: g.pressed.dodge=true
			g.hit()
			g.run_saw()
		g.verify(ok and lock>0 and lock==g.warning and base==g.platforms[0] and g.hp==7 and original==g.shots[0].p,"execution holds world "+str(family))
		g.update_shots()
		g.verify(g.hp==7 and g.pending.has("dodge"),"safe recovery and input "+str(family))
	g.sandbox_case()
	g.spawn(404,228,0)
	g.pressed.saw=true
	g.verify(not s.try_start(g),"no distant teleport")
	g.pressed.saw=false
	g.lab=true
	for i in 6:
		g.lab_index=17+i
		g.room_setup()
		g.pressed.saw=true
		g.verify(s.try_start(g) and s.variant==i,"lab execution "+str(i))
	g.lab=false
	g.lab_index=0
	g.sandbox_case()
	for i in 3:
		g.stage=i
		g.arena=true
		g.boss={"hp":1,"max":100,"p":Vector2(315,154),"hit":0}
		g.hurt_boss(2)
		for frame in range(144,0,-1):
			g.cleared=frame
			g.boss_collapse()
		g.verify(fx.bits.size()==8 and fx.glass,"boss breakup "+str(i))
		fx.clear()
	g.stage=0
	g.sandbox_case()
	g.verify(not fx.glass and not fx.drops and not fx.bits and not fx.stains,"clear on restart")
	g.menu("settings")
	g.idx=3
	g.pressed.ok=true
	g.handle_menu()
	g.verify(g.mode=="splatter","open effects")
	g.handle_menu()
	g.verify(fx.profile==0,"cycle profiles")
	g.pressed.ok=false
	g.pressed.back=true
	g.handle_menu()
	g.verify(g.mode=="settings" and g.idx==3,"back from effects")
	g.menu("play")
	fx.preset(3)
	g.sandbox_case()
	fx.spray(Vector2(155,132),Vector2.LEFT,52,4,.2)
	g.verify(fx.drops.all(func(b): return b.v.x<0),"directional jet")
	fx.splash(g,Vector2.LEFT,true)
	var point=fx.glass.front().pos
	g.camera_x=55
	g.camera_y=-28
	fx.step(g)
	g.verify(fx.glass.front().pos==point and fx.glass.front().age==1,"lens anchored")
	for i in 235: fx.step(g)
	g.verify(not fx.glass and fx.stains,"lens fades before terrain")
	for i in 760: fx.step(g)
	g.verify(not fx.stains,"decals expire")
	g.sandbox_case()
	g.ledge(100,166,200)
	g.decks.install(g.platforms,0,g.decks.LIFT,Vector2(43,27))
	var part=fx.part(Vector2(168,132),2,Vector2(0,2),1,6,.2)
	for i in 50: fx.step(g)
	g.verify(part.support==0,"body settles on deck")
	g.decks.update(g.platforms,90)
	fx.step(g)
	g.verify(absf(part.pos.x-211)<.1,"body follows deck")
	g.decks.install(g.platforms,0,g.decks.PHASE)
	g.decks.update(g.platforms,155)
	fx.step(g)
	g.verify(part.support==-2,"corpse drops from absent deck")
	g.sandbox_case()
	fx.preset(0)
	g.spawn(225,228,0)
	g.kill_mob(g.mobs[0],100,"blade")
	g.verify(not fx.drops and not fx.glass and fx.bits.size()==1,"intact body with gore off")
	fx.preset(3)
	g.sandbox_case()
	g.lab=true
	g.lab_index=17
	g.room_setup()
	g.controls.clear()
	g.synthetic(g.controls,true,JOY_BUTTON_DPAD_LEFT,true)
	g.read_input()
	g.verify(g.pressed.saw and g.saw.try_start(g),"physical binding reaches execution via synthetic pad")
	g.controls.clear()
	g.lab=false
	g.lab_index=0
	g.sandbox_case()

func resource_checks(g):
	var s=g.saw
	for j in 10:
		g.sandbox_case()
		g.spawn(225,228,j)
		var unit=g.mobs[0]
		g.pressed.saw=true
		s.fuel=1
		s.points=40
		var ok=s.try_start(g)
		for frame in 70:
			if not s.target: break
			g.run_saw()
		g.verify(ok and not s.target and not s.fuel and s.points==40,"one unit spent "+g.FOES[j])
		if j in [3,5,6]:
			g.verify(unit.hp==[5,7,33][[3,5,6].find(j)] and unit.stun,"resistant damage "+g.FOES[j])
		else: g.verify(unit.hp<=0 and g.mobs.is_empty(),"full health execution "+g.FOES[j])
	g.sandbox_case()
	g.pressed.saw=true
	g.verify(not s.try_start(g) and s.fuel==3,"no charge on empty input")
	g.sandbox_case()
	s.fuel=0
	g.slash(0)
	g.blade_contact(true)
	g.verify(not s.points,"empty sword")
	for j in [0,1,2]: g.spawn(210+5*j,228,j)
	g.blade_contact(true)
	g.blade_contact(true)
	g.verify(s.points==20,"one credit across three blade targets and repeat contact")
	g.slash(8)
	g.blade_contact(true)
	g.verify(s.points==45,"heavy adds 25")
	for gun in 2:
		g.sandbox_case()
		s.fuel=0
		g.weapon=gun
		g.shoot()
		for i in 20: g.update_shots()
		g.verify(s.points==0,"gun miss "+str(gun))
		g.spawn(225,228,0)
		g.spawn(227,228,1)
		g.cd=0
		g.shoot()
		for i in 20: g.update_shots()
		g.verify(s.points==(35 if gun else 30),"one reward per shot "+str(gun))
	g.sandbox_case()
	s.fuel=0
	for j in 4: g.spawn(205+j*14,228,j)
	g.pressed.nova=true
	g.step_hero()
	g.verify(s.points==25,"one impulse hits four")
	g.sandbox_case()
	s.fuel=0
	g.perfect(null)
	g.verify(s.points==0,"parry alone never refuels")
	g.spawn(218,228,2)
	g.bullet(g.center(),Vector2.RIGHT,3,10,4)
	g.shots.back().credit=s.attack("return")
	for i in 10: g.update_shots()
	g.verify(s.points==20,"reflected impact credits once")
	g.sandbox_case()
	s.fuel=0
	var token=s.attack("blade")
	for i in 24: s.credit_hit(g,token)
	g.verify(s.points==20,"repeated ticks retire shared credit")
	s.credit_hit(g,s.attack("pump"))
	s.credit_hit(g,s.attack("arc"))
	s.credit_hit(g,s.attack("heavy"))
	g.verify(s.fuel==1 and s.points==10 and s.flash_ticks>0,"overflow carries immediately")
	g.spawn(218,228,1)
	g.pressed.saw=true
	g.verify(s.try_start(g) and s.fuel==0 and s.points==10,"immediate use keeps next fraction")
	g.sandbox_case()
	s.fuel=2
	s.points=95
	s.credit_hit(g,s.attack("arc"))
	token=s.attack("pump")
	for i in 12: s.credit_hit(g,token)
	g.verify(s.fuel==3 and not s.points,"capacity clamp")
	s.fuel-=1
	s.credit_hit(g,token)
	g.verify(not s.points,"full tank cannot bank extra pellet")
	g.sandbox_case()
	g.arena=true
	g.boss={"hp":80,"max":80,"p":Vector2(268,196),"hit":0}
	g.pressed.saw=true
	var started=s.try_start(g)
	for i in 32:
		if not s.target: break
		g.run_saw()
	g.verify(started and g.boss.hp==74 and s.fuel==2 and not s.points,"boss strike without execution")
	g.weapon=0
	g.shoot()
	for i in 12: g.update_shots()
	g.verify(s.points==30,"single credit on boss for nine pellets")
	g.sandbox_case()
	s.fuel=1
	for pct in [20,40,60,80,100]:
		s.credit_hit(g,s.attack("blade"))
		var previous=s.fullness(1)
		for i in s.FILL_TICKS:
			s.advance_hud()
			g.verify(s.fullness(1)>=previous,"monotone gauge")
			previous=s.fullness(1)
		g.verify(is_equal_approx(s.fullness(1),float(pct)/100) and s.fullness(0)==1 and s.fullness(2)==0,"HUD fraction "+str(pct))

	g.sandbox_case()
	s.fuel=1
	s.credit_hit(g,s.attack("pump"))
	g.start_level(0,false)
	g.verify(s.fuel==1 and s.points==30 and is_equal_approx(s.meter,.30),"progress survives mission transition")
	g.new_game()
	g.verify(s.fuel==3 and s.points==0 and s.fullness(2)==1.0,"new campaign fills all slots")
	g.sandbox_case()
	s.fuel=0
	g.spawn(235,228,1)
	var distant=g.mobs[0]
	distant.wait=3
	token=s.attack("blade")
	g.kill_mob(distant,3,"blade",Vector2.RIGHT,Vector2.ZERO,true,-1,token)
	g.verify(not s.points and token.amount==20,"inactive targets give no credit")
	g.sandbox_case()
	var fx=g.fluid
	fx.rng.seed=16042
	var middle=0
	var tilts={}
	var centers={}
	var sizes={}
	for i in 160:
		fx.lens_cd=0
		fx.splash(g,Vector2.RIGHT,i%4==0)
		var fresh=fx.glass.back()
		if fresh.slot==6:
			middle+=1
			centers[fresh.pos.round()]=true
		tilts[roundi(fresh.rotation*10)]=true
		sizes[int(fresh.size)]=true
		if i%4==0 and fresh.slot!=6: g.verify(false,"missing center splatter")
	g.verify(middle>55 and centers.size()>45 and tilts.size()>8 and sizes.size()>25,"varied center positions, angles and sizes")
	g.verify(fx.glass.size()<=fx.CAPS[3] and fx.glass.filter(func(a):return a.slot==6).size()<=1,"lens coverage bounded")
	print("LENS sample=",middle," centers=",centers.size()," tilts=",tilts.size()," sizes=",sizes.size())
	for i in 210: fx.step(g)
	g.verify(not fx.glass,"all splashes expired")
	fx.saw_spray(Vector2(185,200),-1,true)
	g.verify(fx.drops.size()==8,"eight particles per active lethal saw step")
	g.sandbox_case()

func capture_gauge(g):
	g.queue_redraw()
	await RenderingServer.frame_post_draw
	return g.get_viewport().get_texture().get_image()

func gauge_checks(g):
	var s=g.saw
	g.sandbox_case()
	var full=await capture_gauge(g)
	s.fuel=0
	var empty=await capture_gauge(g)
	for i in 3:
		var x=63+18*i
		var rows=[]
		for y in range(61,50,-1):
			if full.get_pixel(x,y).r-empty.get_pixel(x,y).r>.45: rows.append(y)
		g.verify(rows.size()==7,"lit rows "+str(rows))
		for j in 5:
			s.credit_hit(g,s.attack("blade"))
			for t in s.FLASH_TICKS: s.advance_hud()
			var pic=await capture_gauge(g)
			var coverage=0.0
			var prev=1.0
			var ordered=true
			for y in rows:
				var low=empty.get_pixel(x,y).r
				var ratio=(pic.get_pixel(x,y).r-low)/(full.get_pixel(x,y).r-low)
				ordered=ordered and ratio<=prev+.025
				coverage+=ratio
				prev=ratio
			var pct=(j+1)*20
			g.verify(ordered and absf(coverage/7.0-pct*.01)<.025,"rendered bottom fill %d %d"%[i,pct])
			if i==1 and j==1: await g.snapshot("motosega-40")
	g.sandbox_case()

func gallery(g):
	await develop_gallery(g)
	await gauge_checks(g)
	g.sandbox_case()
	g.menu("home")
	await g.snapshot("titolo")
	g.menu("splatter")
	await g.snapshot("opzioni")
	g.lab=true
	g.lab_aggro=false
	g.lab_index=17
	g.room_setup()
	g.menu("labmenu")
	await g.snapshot("sala")
	g.menu("moves")
	g.idx=29
	await g.snapshot("tecnica")
	for j in 10:
		g.lab_index=1+j
		g.room_setup()
		g.mobs[0].wait=0
		await g.snapshot("creatura%d"%j)
		var m=g.mobs[0]
		g.kill_mob(m,100,"blade",Vector2(.6,-.6),Vector2.ZERO,true,j%7)
		for step in 6: g.fluid.step(g)
		await g.snapshot("morte%d"%j)
	for i in 6:
		g.lab_index=17+i
		g.room_setup()
		g.pressed.saw=true
		g.saw.try_start(g)
		var used={}
		while g.saw.target:
			g.run_saw()
			if not g.saw.target: break
			var key=g.saw.key()
			g.queue_redraw()
			await RenderingServer.frame_post_draw
			if key in [4,9,13,17,19,23] and not used.has(key):
				used[key]=true
				await g.snapshot("taglio%d-%02d"%[i,key])
		g.verify(used.size()==6 and g.fluid.glass and g.fluid.bits.size()>=2,"cinematic "+str(i))
	g.verify(g.execution_log.size()==144,"all saw poses reached rendering")
	g.lab_index=23
	g.room_setup()
	g.weapon=0
	g.shoot()
	g.update_shots()
	g.update_shots()
	g.fluid.step(g)
	for n in 4: g.fluid.step(g)
	await g.snapshot("scoppio")
	g.lab_data=true
	await g.snapshot("diagnosi")
	g.lab_data=false
	g.lab=false
	g.saw.lab_variant=-1
	for i in 3:
		g.stage=i
		g.sandbox_case()
		g.arena=true
		g.boss={"hp":101,"max":105,"p":Vector2(345,160),"hit":0,"cd":60,"cycle":0}
		await g.snapshot("boss%d"%i)
		g.hurt_boss(105)
		for frame in range(144,49,-1):
			g.cleared=frame
			g.boss_collapse()
			g.fluid.step(g)
			g.flash=maxi(0,g.flash-1)
			if frame==75: await g.snapshot("crollo%d"%i)
	print("VERIFY saw_rendered=",g.execution_log.size()," failures=",g.failures)
	g.finish(g.failures)

var draw_start=0
var render=[]
func before_draw():
	draw_start=Time.get_ticks_usec()
func after_draw():
	if draw_start: render.append(Time.get_ticks_usec()-draw_start)
func metrics(samples):
	var sorted=samples.duplicate()
	sorted.sort()
	return [float(sum_values(samples))/samples.size()/1000,sorted[int(sorted.size()*.99)]*.001,sorted.back()*.001]
func sum_values(samples):
	var total=0
	for v in samples: total+=v
	return total

func stress(g):
	g.stage=3
	g.start_level(2)
	g.banner=0
	g.lab=true
	g.lab_soft=true
	g.lab_aggro=false
	g.lab_index=0
	var fx=g.fluid
	var dt=[]
	var previous=0
	var begin=0
	var sizes=[]
	var os_memory=[]
	var repeats=0
	RenderingServer.frame_pre_draw.connect(before_draw)
	RenderingServer.frame_post_draw.connect(after_draw)
	for i in 1261:
		if i==60:
			render.clear()
			begin=Time.get_ticks_usec()
			previous=begin
		if i%116==0:
			g.mobs.clear()
			for j in 20: g.spawn(31+j%10*45,g.ground_y-int(j/10)*101,j%10)
			g.saw.fuel=3
			g.pressed.saw=true
			if g.saw.try_start(g): repeats+=1
		elif not g.saw.target:
			g.pressed.saw=false
			g.saw.try_start(g)
		if g.saw.target: g.run_saw()
		else:
			g.tick+=1
			g.age_particles()
			g.decks.update(g.platforms,g.tick)
			fx.step(g)
		if i%2==0:
			var p=Vector2(65+(i*19)%347,g.ground_y-115)
			fx.spray(p,Vector2.UP,155,8,PI)
			if i%8==0: fx.scatter(p,i%10,Vector2.LEFT,6)
			if i%30==0: fx.splash(g,Vector2.LEFT,true)
			if i%24==0: g.blast(p)
		for m in g.mobs: m.time+=1
		g.queue_redraw()
		await RenderingServer.frame_post_draw
		if i>=60:
			var now=Time.get_ticks_usec()
			if i>60: dt.append(now-previous)
			previous=now
			if (i-60)%200==0:
				sizes.append(fx.made)
				os_memory.append(OS.get_static_memory_usage())
	RenderingServer.frame_pre_draw.disconnect(before_draw)
	RenderingServer.frame_post_draw.disconnect(after_draw)
	print("STRESS frames=",dt.size()," fps=",1200000000.0/(previous-begin)," frame_ms[mean,p99,max]=",metrics(dt)," render_submit_ms=",metrics(render))
	print("STRESS armor_masks=",fx.masks.size())
	print("STRESS peaks=",fx.peak," executions=",repeats," allocated=",sizes," reused=",fx.pooled," static_bytes=",os_memory)
	g.verify(repeats>=10 and sizes.back()==sizes[2] and fx.peak==[460,64,126,6],"stress steady object pool")
	fx.clear()
	g.verify(not fx.drops and not fx.glass and not fx.stains and not fx.bits,"stress cleanup")
	g.finish(g.failures)

# Capture the actual generated stages and attack properties of both modes.
func combat_profile(g,level):
	g.difficulty=level
	var profile=[g.tier,g.PARRY[g.tier],g.ROLL[g.tier],g.COOLDOWN[g.tier]]
	for stage in g.NAMES.size():
		g.new_game(stage)
		profile.append([g.mobs.duplicate(true),g.items.duplicate(true),g.platforms.duplicate()])
	g.new_game()
	g.sandbox_case()
	g.vel.x=3
	for kind in 10:
		g.spawn(255,228,kind)
		var m=g.mobs.back()
		if kind>=7:
			m.cd=0
			g.scout_step(m,0)
			profile.append([kind,m.hp,m.wind,m.target])
			continue
		for slot in g.PATTERNS[kind].size():
			g.shots.clear()
			g.begin_attack(m,slot)
			g.release(m)
			profile.append([kind,m.hp,m.attack,m.wind,m.duration,m.target,m.cd,g.schedule])
			for shot in g.shots: profile.append([shot.p,shot.v,shot.radius,shot.kind])
	for kind in g.Balance.RADII:
		g.sandbox_case()
		g.bullet(Vector2(5,210),Vector2.RIGHT,430,0,kind)
		profile.append(g.shots[0].radius)
		g.update_shots()
		profile.append([g.hp,g.inv])
	return profile

func develop_checks(g):
	g.lab=false
	g.weapon=0
	g.menu("difficulty")
	g.verify(g.options().slice(3)==["INCUBO","IMPOSSIBILE"],"fifth difficulty after nightmare")
	var reference=combat_profile(g,g.NIGHTMARE)
	g.verify(reference==combat_profile(g,g.IMPOSSIBLE),"identical spawns, loot, attacks, mitigation and ballistics")
	g.new_game()
	g.verify(g.lives==1 and g.stats.difficulty=="IMPOSSIBILE","no extra life on start")
	g.inv=0
	g.hit(false,Vector2.ZERO,3)
	g.verify(g.hp==4 and g.lives==1 and g.mode=="play","normal damage before death")
	g.items=[[g.center(),4]]
	g.step_hero()
	g.verify(g.hp==6 and g.lives==1,"healing never adds lives")
	for stage in range(1,4):
		g.menu("clear")
		g.nav_tap(JOY_BUTTON_A)
		g.verify(g.stage==stage and g.lives==1 and g.hp==7,"no lives on transition "+str(stage))
	g.sector=4
	g.score=g.level_record(g.IMPOSSIBLE)+12345
	var previous=g.level_record(g.NIGHTMARE)
	g.inv=0
	g.hit(true,Vector2.ZERO,7)
	g.verify(g.mode=="play" and not g.lives and not g.hp and g.death,"first death locks the result immediately")
	for frame in g.demise.FINAL_FRAMES: g.demise.advance(g)
	g.verify(g.mode=="over" and not g.death,"first death goes straight to game over after stamp")
	g.verify(g.options()==["RIPROVA","TORNA AL MENU"],"checkpoint recovery forbidden")
	var saved=ConfigFile.new()
	g.verify(saved.load("user://collaudo_ir.cfg")==OK and saved.get_value("records","IMPOSSIBILE",0)==g.score and g.level_record(g.NIGHTMARE)==previous,"independent saved record")
	g.nav_tap(JOY_BUTTON_A)
	g.verify(g.mode=="play" and g.stage==0 and g.sector==0 and g.lives==1 and g.score==0,"retry starts a fresh campaign")
	g.new_game(g.TOWER)
	g.inv=0
	g.hp=1
	g.bullet(g.center()-Vector2(12,0),Vector2.RIGHT,24,0,g.Balance.SNIPER)
	g.update_shots()
	g.verify(g.death and not g.shots,"fatal sniper round starts once")
	for frame in g.demise.FINAL_FRAMES: g.demise.advance(g)
	g.verify(g.mode=="over" and g.hp==0 and g.lives==0,"fatal sniper round")
	g.nav_tap(JOY_BUTTON_A)
	g.verify(g.stage==g.TOWER and not g.sector and g.lives==1,"single mission restarts at first floor")
	for level in g.IMPOSSIBLE:
		g.difficulty=level
		g.new_game()
		g.inv=0
		g.hit(false,Vector2.ZERO,7)
		g.verify(g.death and not g.hp and g.lives==2,"ordinary loss "+str(level))
		for frame in g.demise.RESPAWN_FRAMES: g.demise.advance(g)
		g.verify(not g.death and g.hp==7 and g.lives==2,"ordinary respawn "+str(level))
		g.menu("over")
		g.verify(g.options()[0]=="RIPRENDI SETTORE","ordinary continue "+str(level))
	g.difficulty=1
	g.new_game()
	ammo_checks(g)

func ammo_checks(g):
	for gun in 2:
		g.weapon=gun
		var limit=6 if gun else 12
		for loaded in range(g.CAPACITY+1):
			for spare in range(limit+1):
				g.sandbox_case()
				g.clip=loaded
				g.reserve=spare
				g.items=[[g.center(),1]]
				var points=g.score
				var received=g.stats.get("shells",0)
				var amount=mini(1,6-spare) if gun else mini(g.CAPACITY,g.CAPACITY+12-loaded-spare)
				g.step_hero()
				var correct=g.reserve==mini(limit,spare+amount) and g.clip+g.reserve==loaded+spare+amount
				correct=correct and g.items.size()==int(amount==0) and g.score==points+(75 if amount else 0)
				correct=correct and g.stats.get("shells",0)==received+amount and (not amount or g.reward=="SCORTA +"+str(amount))
				g.verify(correct,"pickup gun=%d clip=%d spare=%d"%[gun,loaded,spare])
	g.weapon=0
	g.sandbox_case()
	g.clip=0
	g.reserve=12
	g.pressed.reload=true
	g.step_hero()
	g.step_hero(18)
	g.verify(g.clip==1 and g.reserve==11 and g.loading,"manual loading unchanged at new cap")
	g.items=[[g.center(),1],[g.center(),1]]
	g.step_hero()
	g.verify(g.clip==6 and g.reserve==12 and not g.loading and g.items.size()==1,"full reload stops and duplicate remains")
	g.step_hero(22)
	g.verify(g.items.size()==1 and g.clip==6 and g.reserve==12,"no repeated collection at cap")
	g.shoot()
	g.step_hero()
	g.verify(g.items.is_empty() and g.clip==6 and g.reserve==12 and g.reward=="SCORTA +1","retained pickup fills last slot")
	g.sandbox_case()
	g.give_shell(1,"ARENA")
	g.verify(g.clip==6 and g.reserve==1,"ordinary combat reward stays one")

func develop_gallery(g):
	g.menu("difficulty")
	g.idx=g.IMPOSSIBLE
	await g.snapshot("impossibile")
	g.menu("weapon")
	await g.snapshot("pompa")
	g.difficulty=g.IMPOSSIBLE
	g.weapon=0
	g.new_game()
	g.sandbox_case()
	g.items=[[g.center(),1],[g.center(),1]]
	g.step_hero()
	g.dash_cd=21
	await g.snapshot("scorta")
	g.hit(true,Vector2.ZERO,7)
	for i in g.demise.FINAL_FRAMES:
		if i in [0,5,11,15,20,32,49,68,75] or "--death-frames" in OS.get_cmdline_user_args():
			await g.snapshot("died-%02d"%i)
		g.demise.advance(g)
	await g.snapshot("sconfitta")
	g.difficulty=1
	g.new_game()
	g.sandbox_case()
	g.hit(true,Vector2.ZERO,7)
	for i in g.demise.RESPAWN_FRAMES:
		if "--death-frames" in OS.get_cmdline_user_args(): await g.snapshot("return-%02d"%i)
		g.demise.advance(g)
	await g.snapshot("respawn")
	g.lab=true
	g.room_setup()
	g.lab_data=true
	await g.snapshot("diagnostica")
	g.lab_data=false
	g.lab=false
	g.difficulty=1
	g.new_game()

func finish_sequence(g):
	for frame in g.demise.duration: g.demise.advance(g)

func death_checks(g):
	var d=g.demise
	var fx=g.fluid
	g.lab=false
	g.weapon=0
	for level in g.LEVELS.size():
		g.difficulty=level
		g.new_game()
		var attempts=g.lives
		for left in range(attempts-1,-1,-1):
			g.inv=0
			g.clip=3
			g.reserve=8
			g.saw.fuel=1
			g.saw.points=45
			g.bullet(g.center()-Vector2(12,0),Vector2.RIGHT,24,0,g.Balance.SNIPER)
			g.bullet(g.center()-Vector2(12,0),Vector2.RIGHT,24,0,g.Balance.SNIPER)
			g.hp=1
			g.update_shots()
			var stamp=g.stats.get("death_sequence",0)
			g.verify(g.death and g.hp==0 and g.lives==left and g.shots.is_empty() and stamp==attempts-left,"single lethal collision %d/%d"%[level,left])
			g.verify(fx.drops.size()>=300 and fx.bits.size()>=16 and d.plates.size()==9,"whole player burst")
			var seen=[]
			var valid=true
			var total=d.RESPAWN_FRAMES if left else d.FINAL_FRAMES
			for i in total:
				if not seen.has(d.phase): seen.append(d.phase)
				g.hit(true,Vector2.ZERO,99)
				valid=valid and d.age==i and g.hp==0 and g.mode=="play" and g.lives==left
				d.advance(g)
			g.verify(valid and seen==[d.Phase.BURST,d.Phase.FLOW,d.Phase.STAMP,d.Phase.HOLD,d.Phase.EXIT] and g.stats.death_sequence==stamp,"all phases without duplicate hit")
			g.verify(not g.death and not d.plates and not d.streams and not d.flecks and not g.particles and not fx.bits and not fx.drops and not fx.stains and not fx.glass,"cleanup before handoff")
			g.verify(g.clip==3 and g.reserve==8 and g.saw.fuel==1 and g.saw.points==45,"resources kept")
			if left:
				g.hit(true,Vector2.ZERO,7)
				g.verify(g.hp==7 and g.mode=="play" and g.inv==145 and g.lives==left,"protected respawn")
			else: g.verify(g.mode=="over" and g.hp==0,"game over after final stamp")
	g.difficulty=1
	g.new_game()
	for profile in 4:
		g.lab=true
		g.room_setup()
		fx.preset(profile)
		g.hit(true,Vector2.ZERO,7)
		g.verify(g.death and (d.streams.is_empty()==(profile==0)) and (fx.bits.is_empty()==(profile<2)),"splatter preset "+str(profile))
		finish_sequence(g)
		g.verify(g.hp==7 and g.lives==3,"training reset without lost life")
	g.lab=false
	g.new_game(g.TOWER)
	g.start_level(4)
	g.inv=0
	fx.option[1]=0
	g.hit(true,Vector2.ZERO,7)
	d.advance(g)
	g.verify(fx.drops and not d.streams and d.origin.y<0,"tower coordinates and lens disabled")
	g.menu("pause")
	finish_sequence(g)
	g.verify(g.mode=="pause" and not g.death and g.hp==7,"deferred pause after focus loss")
	g.menu("play")
	fx.preset(3)
	g.inv=0
	g.hit(true,Vector2.ZERO,7)
	g.menu("home")
	g.verify(not g.death and not fx.drops and not g.particles and not d.streams,"cancel on scene exit")
	g.new_game()

func death_bench(g):
	var d=g.demise
	var intervals=[]
	var previous=0
	var high=0
	var fx=g.fluid
	var rendered=0
	g.difficulty=1
	g.lab=false
	g.new_game()
	fx.preset(3)
	for cycle in 12:
		g.sandbox_case()
		g.lives=1 if cycle%2 else 2
		if cycle%3==0: g.hero.y=90
		for j in 14: g.spawn(36+j%7*67,228-int(j/7)*92,j%10)
		g.animation_log.clear()
		g.hit(true,Vector2.ZERO,7)
		var total=d.duration
		if g.capture and g.fx and not cycle:
			g.verify(g.pool.any(func(p):return p.playing and p.stream==g.clips.boom),"audible explosion triggered")
		for i in total:
			g.queue_redraw()
			await RenderingServer.frame_post_draw
			var now=Time.get_ticks_usec()
			if g.capture and g.fx and not cycle and i==d.IMPACT_AT:
				g.verify(g.pool.any(func(p):return p.playing and p.stream==g.clips.smash),"stamp audio triggered")
			if cycle and previous: intervals.append(now-previous)
			previous=now
			rendered+=1
			d.advance(g)
		g.verify(g.animation_log.is_empty() and not g.death,"no player on either drawing layer "+str(cycle))
		if g.mode=="play":
			g.queue_redraw()
			await RenderingServer.frame_post_draw
			g.verify(not g.animation_log.is_empty(),"player drawn on respawn")
		if cycle==3: high=fx.made
		previous=0
	# Different floor heights can increase peak stain demand, never exceed the caps.
	g.verify(fx.made<=fx.CAPS[0]+fx.CAPS[1]+fx.CAPS[2] and not fx.drops and not fx.stains and not fx.bits,"bounded pool after 12 deaths")
	print("DEATH rendered=",rendered," frame_ms[mean,p99,max]=",metrics(intervals)," objects=",high,"/",fx.made," failures=",g.failures)
	g.finish(g.failures)
