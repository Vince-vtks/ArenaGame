extends RefCounted

func checks(g):
	g.lab=false
	g.stage=0
	g.difficulty=1
	g.sandbox_case()
	var s=g.saw
	var fx=g.fluid
	g.verify("Carnage" in ProjectSettings.get_setting("application/config/name") and g.controls.path=="user://comandi-carnage.cfg","separate profile namespace")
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
	for level in 4:
		for gun in 2:
			for j in 10:
				g.sandbox_case()
				g.difficulty=level
				g.weapon=gun
				g.spawn(225,228,j)
				var victim=g.mobs[0]
				victim.hp=1
				var cost=s.cost(victim)
				g.pressed.saw=true
				var ok=s.try_start(g)
				var steps=0
				while s.target and steps<70:
					g.run_saw()
					steps+=1
				g.verify(ok and g.mobs.is_empty() and s.fuel==2-cost and s.cooldown==52 and steps in range(42,66) and fx.glass and g.saw_safe==12,"execution %d %d %d"%[level,gun,j])
	g.sandbox_case()
	g.difficulty=1
	g.spawn(230,228,0)
	var unit=g.mobs.front()
	g.pressed.saw=true
	s.fuel=0
	g.verify(not s.try_start(g) and s.fuel==0 and unit.hp==6,"no fuel")
	s.gain(g,5)
	g.verify(s.fuel==1,"resource recovery")
	g.spawn(216,228,5)
	g.mobs.back().hp=1
	g.verify(not s.try_start(g) and s.fuel==1,"two units for heavy")
	g.mobs.pop_back()
	g.verify(s.try_start(g) and not s.lethal,"raw strike on intact enemy")
	while s.target: g.run_saw()
	g.verify(unit.hp==2 and unit.stun and s.fuel==0 and not s.try_start(g),"strike disables but cannot chain")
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

func gallery(g):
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
