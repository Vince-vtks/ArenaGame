extends Node2D

const GOLD = Color("ffc954")
const ICE = Color("75ffed")
const RED = Color("ff6248")
const INK = Color("101127")
const Spire=preload("res://spire.gd")
const TOWER=3
var mission=-1
const NAMES = ["PORTO DI RUGGINE","PASSO BOREALE","CITTADELLA ZERO","GUGLIA VOLTA"]
const CHIEFS = ["MASTICE","NAUTILO","SOVRANO"]
const CAPACITY=6
const PROFILE_PATH="user://profilo-carnage-develop.cfg"
const PUMP_RESERVE=12
const ARC_RESERVE=6
const RANKS=["D","C","B","A","S","SS","SSS"]
var reserve=0
var fire_buffer=0
var blast_id=0
var kick=Vector2.ZERO
var flair=0.0
var style_recent=[]
var last_hit_tick=-999
var last_kill=-999
var last_damage=-999
var last_blade=-999
var reward_timer=0
var reward=""
var reward_chain=0
var air_rebate=false
var variant=0
var last_variant={}
var pose_mask={}
var sheet_check=-1
var prev_move=-1
var prev_face=1
var dodge_window=0
var dodge_glow=0
var dash_awarded=false
var virtual_pad=false
var controls=preload("res://controls.gd").new()
var lab=false
var lab_index=0
var lab_aggro=true
var lab_data=false
var lab_respawn=0
var control_page=0
var input_log=[]
var move_log=[]
var mouse_vector=Vector2.ZERO
var heavy_dir=Vector2.ZERO
var airborne_dash=false
var dodge_dir=Vector2.RIGHT
var dash_axis=Vector2.RIGHT
var drop_intent=false
var device_message=""
var device_time=0
var is_just=false
var parry_time=0
var precision=0
var hurt_side=1
var hurt_weight=0
var landing_force=0.0
var carry=0
var swing_entry=0
var animation_log={}
var previous_move_tick=-1000
var gun_pose=0
var draw_timer=0
var aim_hold=false
var was_independent=false
var bridge=0
var key_buffer={}
var experiment=""
var traced={}
var laser_gap=0
var curtain=0
var curtain_side=1
var curtain_used=false
var curtain_spent=false
var laser_last=-500
var laser_shortest=999
var arena_intro=0
var shell_lock=0
const FLOOR_Y = 228
var tex = {}
var clips = {}
var pool = []
var channel = 0
var music = AudioStreamPlayer.new()
var cfg = ConfigFile.new()
var vol = 6
var fx = 8
var full = false
var best = 0
var mode = "home"
var previous = "home"
var idx = 0
var clock = 0
var tick = 0
var stage = 0
var weapon=0
var score = 0
var lives = 3
var hp = 7
var charges = 3

var cd = 0
var inv = 0
var face = 1
var hero = Vector2.ZERO
var vel = Vector2.ZERO
var grounded = true
var grace = 0
var buffer = 0
var low = false
const Balance=preload("res://balance.gd")
var camera_y=0.0
var hero_step=Vector2.ZERO
var flight=0
var salvo_hit=false
var salvo_dodge=false
const Moves=preload("res://moves.gd")
const LEVELS=["FACILE","NORMALE","DIFFICILE","INCUBO","IMPOSSIBILE"]
const NIGHTMARE=3
const IMPOSSIBLE=4
const PARRY=[14,11,9,7]
const ROLL=[9,7,6,5]
const COOLDOWN=[38,46,49,52]
# Only tier may index combat tables. Difficulty is the menu and record ID.
var difficulty=1
var tier:int:
	get: return NIGHTMARE if difficulty==IMPOSSIBLE else difficulty
var one_life:bool:
	get: return difficulty==IMPOSSIBLE and not lab and not training
var run_level=-1
var aim=Vector2.RIGHT
var stick=Vector2.ZERO
var clip=CAPACITY
var loading=0
var recoil=0
var charge=0
var heavy_queue=0
var next_style=-1
var hurt=0
var demise=preload("res://death_sequence.gd").new()
var death:bool:
	get: return demise.phase!=demise.Phase.INACTIVE
var land=0
var accel=0
var brake=0
var failed=0
var success=0
var air_chain=0
var age=0
var connected=false
var streak=0
var lockout=0
var diagnostics=preload("res://carnage_checks.gd").new()
var fluid=preload("res://blood.gd").new()
var saw=preload("res://chainsaw.gd").new()
var lab_soft=false
var saw_safe=0
var notice_time=0
var notice_text=""
var without_saw=false
var cue_alt={}
var foley_gate={}
var burning=0
var blade_credit=null
var execution_log={}
const SOUNDS=["start","idle","rev","grind","brake","steel","wet","slice","rip","land","burst","lens","prime"]

var schedule=0
var impact_ring=0
var fire_link=0
var strike_dir=1
var air_budget=3
var buffered_dir=Vector2.ZERO
var last_choice=[-1,-1,-1,-1,-1,-1,-1]
var guard_buffer=0
var dash_buffer=0
var camera_x = 0.0
var limit = 0
const SPAN=1500
const VIOLET=Color("ff4bad")
const FOES=["RAZOR","FURIA","IRIDE","BASTIONE","ARPIA","SISMA","REGGENTE","AGO","TRIADE","PRISMA"]
const LIFE=[6,8,5,11,5,13,38,6,7,8]
const STOPS=[
	[["DOGANA","00","20"],["FARO","7","07","3771"],["SILOS","42","32"],["FONDERIA","50","14","31"],["ARSENALE","23","6"]],
	[["CANALE","24","01","44"],["CAVA","53","21"],["TRALICCI","84","3078","1478"],["FRANA","15","05","41"],["GHIACCIAIO","34","224","51"],["OSSERVATORIO","25","64"]],
	[["CINTA","31","223","50"],["FOSSA","51","14","340"],["TORRI","424","33","52"],["CONDOTTI","110","54","213"],["PRISMA","790","7841","78903"],["FORGIA","530","12","43","55"],["TRONO","32","514","62"]],
	Spire.ROUTES
]
var relays=[]
var hazard=0
var training=0
var sector=0
var dash=0
var dash_cd=0
var dash_dir=1
var guard=0
var guard_cd=0
var counter=0
var swing=0
var style=0
var combo=0
var chain=0
var queued=0
var struck=[]
var hops=1
var jet=0
var drop=0
var freeze=0
var pending={}
var stats={}
var zone = 0
var wave = 0
var delay = 0
var arena = false
var boss = {}
var mobs = []
var shots = []
var items = []
var particles = []
const Decks=preload("res://decks.gd")
var decks=Decks.new()
var ground_y=FLOOR_Y
var platforms = []
var shake = 0
var flash = 0
var banner = 0
var cleared = 0
var last = {}
var keys = {}
var pressed = {}
var testing = false
var capture = false
var tests = 0
var test_hits = 0
var start_ms = 0

var audit=false
var quitting = false

func finish(code=0):
	if quitting: return
	quitting=true
	music.stop()
	music.stream=null
	for player in pool:
		player.stop()
		player.stream=null
	var deadline=Time.get_ticks_msec()+(750 if not testing or capture else 0)
	while Time.get_ticks_msec()<deadline:
		await get_tree().process_frame
	get_tree().quit(code)

func _ready():
	get_tree().auto_accept_quit=false
	Engine.max_fps = 60
	audit = "--audit" in OS.get_cmdline_user_args()
	testing = audit or "--collaudo" in OS.get_cmdline_user_args()
	capture = "--foto" in OS.get_cmdline_user_args()
	virtual_pad="--pad" in OS.get_cmdline_user_args()
	controls.virtual=testing
	if not testing and "--carnage-gallery" not in OS.get_cmdline_user_args() and "--stress" not in OS.get_cmdline_user_args() and "--gallery" not in OS.get_cmdline_user_args() and "--reel" not in OS.get_cmdline_user_args():
		controls.restore()
		Input.joy_connection_changed.connect(pad_connection)
		var present=Input.get_connected_joypads()
		if present:
			controls.select(present[0],Input.get_joy_name(present[0]))
			print("PAD ",Input.get_joy_name(present[0]))
	for n in ["masthead","brood","wounds","saw","lens","spill","remains","aberrations","font","logo","bastion","icon","legion","duel","kinetic","cylinder","reactor","glow"]:
		tex[n] = load("res://art/"+n+".png")
	for i in 3:
		for n in ["sky","far","mid","deck","boss","props"]:
			tex[n+str(i)] = load("res://art/"+n+str(i)+".png")
	if DisplayServer.get_name()!="headless": fluid.prime(tex)
	# Godot can submit a canvas draw even on the headless display driver.
	demise.prime()
	for n in ["arc","bore","latch","shot","nova","boom","hurt","jump","take","click","bolt","hit","dash","guard","jet","clang","alarm","slice","smash"]:
		clips[n] = load("res://art/"+n+".wav")
	for s in SOUNDS:
		for i in 2:
			var key="ce_"+s+str(i)
			clips[key]=load("res://art/"+key+".wav")
	for i in 55: clips["fx"+str(i)]=load("res://art/fx%d.wav"%i)
	for i in 16:
		var snd = AudioStreamPlayer.new()
		add_child(snd)
		pool.append(snd)
	add_child(music)
	music.stream = load("res://art/bach.wav")
	music.stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	music.stream.loop_end = music.stream.get_length()*music.stream.mix_rate
	cfg.load(PROFILE_PATH)
	best = cfg.get_value("game","record",0)
	vol = cfg.get_value("game","music",6)
	fx = cfg.get_value("game","fx",8)
	full = cfg.get_value("game","full",false)
	fluid.restore(cfg)
	without_saw="--nosaw" in OS.get_cmdline_user_args()
	apply_options()
	if (not testing or capture) and "--carnage-gallery" not in OS.get_cmdline_user_args() and "--stress" not in OS.get_cmdline_user_args() and "--reel" not in OS.get_cmdline_user_args() and "--gallery" not in OS.get_cmdline_user_args(): music.play()
	start_ms = Time.get_ticks_msec()
	if "--carnage-gallery" in OS.get_cmdline_user_args() or "--stress" in OS.get_cmdline_user_args():
		audit=true
		testing=true
		controls.virtual=true
		read_input()
		if "--death-bench" in OS.get_cmdline_user_args(): diagnostics.death_bench(self)
		elif "--stress" in OS.get_cmdline_user_args(): diagnostics.stress(self)
		else:
			Engine.max_fps=0
			diagnostics.gallery(self)
		return
	if audit:
		checks()
		return
	if "--reel" in OS.get_cmdline_user_args():
		audit=true
		testing=true
		controls.virtual=true
		Engine.max_fps=0
		read_input()
		reel()
		return
	if "--gallery" in OS.get_cmdline_user_args():
		audit=true
		testing=true
		read_input()
		gallery()
		return
	if capture and not testing:
		snapshot("menu")
		get_tree().create_timer(.85).timeout.connect(finish)
	if testing:
		if "--realtime" not in OS.get_cmdline_user_args(): Engine.max_fps = 0
		for i in LEVELS.size():
			if "--level"+str(i) in OS.get_cmdline_user_args(): difficulty=i
		for test in ["blade","gun","noguard","nodash"]:
			if "--"+test in OS.get_cmdline_user_args(): experiment=test
		print("MODE ",LEVELS[difficulty]," ",experiment," pad=",virtual_pad)
		if "--arc" in OS.get_cmdline_user_args(): weapon=1
		var route=3 if "--spire" in OS.get_cmdline_user_args() else -1
		for i in NAMES.size():
			if "--mission"+str(i) in OS.get_cmdline_user_args(): route=i
		new_game(route)

func level_record(level):
	return cfg.get_value("records",LEVELS[level],0)

func save():
	if lab or (testing and not audit): return
	fluid.store_in(cfg)
	best = maxi(best,score)
	if run_level>=0 and not training and score>level_record(run_level):
		cfg.set_value("records",LEVELS[run_level],score)
	for k in {"record":best,"music":vol,"fx":fx,"full":full}:
		cfg.set_value("game",k,{"record":best,"music":vol,"fx":fx,"full":full}[k])
	cfg.save("user://collaudo_ir.cfg" if audit else PROFILE_PATH)

func _notification(what):
	if what == NOTIFICATION_WM_WINDOW_FOCUS_OUT and not testing and controls:
		controls.clear()
		if mode=="play": menu("pause")
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save()
		finish()

func apply_options():
	music.volume_db = linear_to_db(vol*0.036)
	if not testing:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if full else DisplayServer.WINDOW_MODE_WINDOWED)

func sound(n,level=1.0):
	if quitting or fx==0 or (testing and not capture): return
	var snd = pool[channel]
	channel = (channel+1)%pool.size()
	snd.stream = clips[n]
	snd.pitch_scale = randf_range(.93,1.08)
	snd.volume_db = linear_to_db(.06*fx*level)
	snd.play()

func foley(n,level=.7):
	if testing and not capture: return
	if n in ["land","wet","slice","burst","rip"]:
		if fluid.frames-foley_gate.get(n,-20)<4: return
		foley_gate[n]=fluid.frames
	var take=1-cue_alt.get(n,0)
	cue_alt[n]=take
	sound("ce_"+n+str(take),level)

func callout(message):
	notice_text=message
	notice_time=46

func notice(message,id,bonus):
	if training: return
	style_gain(id,bonus)
	callout(message)

func pad_connection(id,connected):
	if connected:
		controls.select(id,Input.get_joy_name(id))
		device_message="CONTROLLER COLLEGATO"
	elif controls.device==id:
		controls.clear()
		controls.device=-1
		controls.gamepad=false
		device_message="CONTROLLER SCOLLEGATO"
		if mode=="play": menu("pause")
	device_time=145

func _input(event):
	if not testing:
		if mode=="help" and controls.capture=="" and event is InputEventKey and event.keycode==KEY_F10 and event.pressed:
			controls.defaults()
			controls.write()
			controls.clear()
			controls.last_binding="PREDEFINITI RIPRISTINATI"
			return
		controls.feed(event)

func read_input():
	keys=controls.poll(mode=="play")
	stick=controls.target
	mouse_vector=get_local_mouse_position()-(center()-Vector2(camera_x,camera_y))
	if testing and not audit and not quitting:
		pilot()
		if virtual_pad:
			controls.clear()
			controls.select(0,"Xbox virtual")
			if mode=="play":
				for k in controls.pad:
					if keys.get(k,false):
						synthetic(controls,true,controls.pad[k],true)
			elif keys.ok: synthetic(controls,true,JOY_BUTTON_A,true)
			keys=controls.poll(mode=="play")
			stick=controls.target
	if device_time: device_time-=1
	for k in keys:
		pressed[k]=keys[k] and not last.get(k,false)
		if lab and pressed[k] and mode=="play":
			input_log.push_front(k.to_upper())
			if input_log.size()>4: input_log.pop_back()
	last=keys.duplicate()

func menu(m):
	if death:
		if m=="pause":
			demise.pause_after=true
			return
		demise.reset()
		particles.clear()
		fluid.clear()
		shake=0
		flash=0
	if m=="pause" and lab: m="labmenu"
	if m=="home" and lab:
		lab=false
		score=0
		lab_data=false
		controls.clear()
	mode=m
	idx=0
	music.stream_paused = m in ["pause","labmenu","moves","guide"] or (m in ["settings","help","splatter"] and previous in ["labmenu","pause"])

const LOADOUT=["FUCILE A POMPA","REVOLVER"]
const ROUTE_TEXT=[
	["Quattro missioni in sequenza.","Conserva punti e scorte."],
	["Dogana, fonderia e sentinelle.","Impara i tempi degli agganci."],
	["Ascensori e ponti sotto tensione.","Spezza la linea dei tiratori."],
	["Nuclei, salve e passerelle mobili.","Raggiungi il Sovrano."],
	["Sei piani da conquistare.","Sali tra scariche e cecchini."]]
var route_choice=0

func options():
	match mode:
		"route": return ["CAMPAGNA"]+NAMES
		"difficulty": return LEVELS
		"weapon": return LOADOUT
		"home": return ["INIZIA","COMANDI","IMPOSTAZIONI","TUTORIAL","ALLENAMENTO","ESCI"]
		"pause": return ["RIPRENDI","COMANDI","IMPOSTAZIONI","BESTIARIO","TECNICHE","TORNA AL MENU"]
		"settings": return ["MUSICA       < %02d >"%vol,"EFFETTI      < %02d >"%fx,"SCHERMO   "+("INTERO" if full else "FINESTRA"),"SPLATTER","INDIETRO"]
		"over":
			if one_life: return ["RIPROVA","TORNA AL MENU"]
			return ["RIPRENDI SETTORE","RIPROVA","TORNA AL MENU"]
		"clear": return ["PROSSIMA MISSIONE"]
		"win": return ["TORNA AL MENU"]
	return ["INDIETRO"]

func effects_menu():
	var dx=int(pressed.right)-int(pressed.left)
	idx=posmod(idx+int(pressed.down)-int(pressed.up),10)
	if pressed.back or (pressed.ok and idx==9):
		if not testing:
			fluid.store_in(cfg)
			cfg.save(PROFILE_PATH)
			controls.write()
		menu("settings")
		idx=3
		return
	if pressed.ok: dx=1
	if not dx: return
	if idx==0: fluid.preset(posmod((fluid.profile if fluid.profile<4 else 3)+dx,4))
	elif idx in range(1,8):
		var key=idx-1
		if key in [1,6]: fluid.option[key]=1-fluid.option[key]
		else:
			var new_value=fluid.option[key]+5*dx
			fluid.option[key]=clampi(new_value,0,100)
		fluid.profile=4
		if idx in [1,2,4,5,7]: fluid.clear()
	elif idx==8:
		controls.strength=clampi(controls.strength+5*dx,0,100)
		controls.vibration("saw")
	sound("click")

func effects_ui():
	panel(53,10,374,249)
	label("SPLATTER",240,21,RED,2,true)
	var names=["PROFILO","SANGUE","SCHIZZI SULLO SCHERMO","OPACITA SCHIZZI","PERSISTENZA","PARTICELLE","SCOSSA TELECAMERA","SMEMBRAMENTI","VIBRAZIONE PAD","INDIETRO"]
	for i in names.size():
		var y=49+i*18
		var text=""
		if i==0: text=fluid.PRESETS[fluid.profile] if fluid.profile<4 else "PERSONALE"
		elif i==8: text=str(controls.strength)+"%"
		elif i<8:
			var val=fluid.option[i-1]
			text=("SI" if val else "NO") if i in [2,7] else str(val)+"%"
		if i==idx: panel(72,y,337,16,GOLD)
		label(names[i],81,y+3,INK if idx==i else Color.WHITE)
		if text: label("< "+text+" >",340,y+3,INK if idx==i else ICE,1,true)
	label("SX/DX CAMBIA    "+back_hint()+" SALVA E TORNA",240,236,GOLD,1,true)

func handle_menu():
	if mode=="splatter":
		effects_menu()
		return
	if mode=="labmenu":
		room_menu()
		return
	if mode=="help":
		bindings_menu()
		return
	if mode in ["guide","moves"]:
		idx=posmod(idx+int(pressed.right or pressed.down)-int(pressed.left or pressed.up),10 if mode=="guide" else Moves.DATA.size()+1)
		if pressed.back or pressed.ok or pressed.pause: menu("pause")
		return
	var opts = options()
	var dy = int(pressed.down)-int(pressed.up)
	if dy:
		idx=posmod(idx+dy,opts.size())
		sound("click")
	if pressed.back or (pressed.pause and mode=="pause"):
		if mode in ["help","settings","guide"]:
			save()
			menu(previous)
		elif mode=="pause": menu("play")
		elif mode=="weapon":
			menu("difficulty")
			idx=difficulty
		elif mode=="difficulty":
			menu("route")
			idx=route_choice
		elif mode in ["route","over","win"]: menu("home")
		return
	if mode=="settings" and idx<3:
		var dx = int(pressed.right)-int(pressed.left)
		if pressed.ok: dx=1
		if dx:
			if idx==0: vol=clampi(vol+dx,0,10)
			if idx==1: fx=clampi(fx+dx,0,10)
			if idx==2: full=not full
			apply_options()
			sound("click")
		return
	if not pressed.ok: return
	sound("click")
	if mode=="route":
		route_choice=idx
		menu("difficulty")
		idx=difficulty
		return
	if mode=="weapon":
		weapon=idx
		new_game(route_choice-1)
		return
	if mode=="difficulty":
		difficulty=idx
		menu("weapon")
		idx=weapon
		return
	match opts[idx]:
		"INIZIA":
			menu("route")
			idx=route_choice
		"SPLATTER": menu("splatter")
		"RIPROVA": new_game(mission)
		"ALLENAMENTO":
			lab=true
			room_setup()
			menu("labmenu")
		"TUTORIAL":
			new_game(0)
			training=1
			banner=0
			mobs.clear()
			items.clear()
			decks.clear()
			platforms=[Rect2(170,108,140,16)]
		"TECNICHE": menu("moves")
		"BESTIARIO":
			previous=mode
			menu("guide")
		"COMANDI","IMPOSTAZIONI":
			previous=mode
			control_page=int(controls.gamepad)
			controls.pad_page=controls.gamepad
			menu("help" if opts[idx]=="COMANDI" else "settings")
		"INDIETRO":
			save()
			menu(previous)
		"RIPRENDI": menu("play")
		"RIPRENDI SETTORE":
			var resume=sector
			score=0
			lives=3
			start_level(resume if stage==TOWER else 0,false)
			if stage==TOWER: return
			sector=resume
			camera_x=sector*SPAN
			hero.x=camera_x+(152 if sector==STOPS[stage].size() else 70)
			for m in mobs.duplicate():
				if m.p.x<camera_x: mobs.erase(m)
		"TORNA AL MENU":
			save()
			music.pitch_scale=1
			menu("home")
		"PROSSIMA MISSIONE":
			stage+=1
			start_level(0,false)
		"ESCI":
			save()
			finish()

func new_game(selection=-1):
	lab=false
	mission=selection
	stage=maxi(0,selection)
	clip=CAPACITY
	reserve=0
	run_level=difficulty
	stats={"difficulty":LEVELS[run_level]}
	score=0
	lives=1 if difficulty==IMPOSSIBLE else 3
	start_level()

func spawn(x,y,kind,delay_frames=0):
	var life=LIFE[kind]
	mobs.append({"p":Vector2(x,y),"base":Vector2(x,y),"type":kind,"hp":life,"max":life,"cd":18+int(x)%27,"hit":0,"dir":-1,"wind":0,"attack":-1,"active":0,"stun":0,"target":Vector2.ZERO,"cycle":0,"wait":delay_frames,"spent":false,"recover":0,"awake":false,"vy":0.0,"vx":0.0,"slot":0,"total":0,"duration":0,"last_move":-1,"turn":0,"evade":0,"juggle":0,"tough":0,"stance":0,"flank":false,"time":0,"follow":false,"walk":false,"evade_cd":0,"react":0,"origin":Vector2.ZERO,"ray":Vector2.ZERO,"locked":false,"beam":0,"flashes":0,"lasers":0,"shock":0,"immunity":0})

func reset_skills(refill):
	for k in ["guard","guard_cd","counter","dash","dash_cd","chain","swing","drop","jet","combo","queued","freeze","grace","buffer"]:
		set(k,0)
	hops=1
	low=false
	aim=Vector2.RIGHT
	if stage==0:
		clip=CAPACITY
		reserve=0
	style_recent.clear()
	last_variant.clear()
	pose_mask.clear()
	prev_move=-1
	kick=Vector2.ZERO
	drop_intent=false
	heavy_dir=Vector2.ZERO
	parry_time=0
	precision=0
	bridge=0
	gun_pose=0
	is_just=false
	previous_move_tick=-1000
	dash_awarded=false
	air_rebate=false
	last_hit_tick=-999
	last_kill=-999
	last_damage=-999
	last_blade=-999
	laser_last=-500
	volley.clear()
	flight=0
	hero_step=Vector2.ZERO
	warning=0
	result_time=0
	beat=0
	flair=0
	for k in ["laser_gap","curtain","arena_intro","fire_buffer","reward_chain","reward_timer","dodge_window","dodge_glow","shell_lock"]:
		set(k,0)
	fluid.clear()
	saw.reset(refill)
	saw_safe=0
	notice_time=0
	blade_credit=null
	air_budget=3
	for k in ["loading","recoil","charge","heavy_queue","hurt","land","accel","brake","failed","success","air_chain","age","streak","lockout","schedule","impact_ring","fire_link","guard_buffer","dash_buffer","carry"]:
		set(k,0)
	next_style=-1
	connected=false
	pending.clear()
	key_buffer.clear()
	struck.clear()

func ledge(x,y,w,loot=0):
	platforms.append(Rect2(x,y,w,16))
	if loot: items.append([Vector2(x+w*.5,y-16),loot])

func start_level(checkpoint=0,refill=true):
	menu("play")
	music.pitch_scale=[1.0,1.08,1.16,1.12][stage]
	tick=0
	cleared=0
	camera_x=0
	camera_y=0
	ground_y=FLOOR_Y
	hero=Vector2(44,FLOOR_Y)
	vel=Vector2.ZERO
	grounded=true
	zone=0
	wave=0
	arena=false
	boss={}
	reset_skills(refill)
	last_choice.fill(-1)
	sector=0
	relays.clear()
	hazard=0
	training=0
	limit=SPAN*STOPS[stage].size()
	face=1
	hp=7
	inv=60
	charges=1

	shake=0
	flash=0
	banner=135
	buffer=0
	cd=0
	mobs.clear()
	particles.clear()
	shots.clear()
	items.clear()
	platforms.clear()
	decks.clear()
	if stage==TOWER:
		sector=checkpoint
		Spire.prepare(self)
		hero=Vector2(240,ground_y)
		camera_y=ground_y-FLOOR_Y
		return
	# Patrols, supply routes and arena terrain are independent of reinforcement timing.
	var terrain=[
		[[270,173,120],[510,112,160],[820,164,120],[1090,158,120],[1310,109,120]],
		[[145,125,120],[400,165,120],[610,108,160],[845,120,120],[1070,112,120],[1270,169,160]],
		[[265,158,160],[510,100,120],[720,158,200],[1110,174,120],[1230,113,120],[1360,172,80]],
		[[70,169,120],[295,109,200],[605,141,120],[794,99,160],[1100,132,120],[1320,132,120]],
		[[230,118,160],[455,177,200],[732,116,160],[1050,164,120],[1230,106,160]],
		[[98,105,160],[355,166,120],[570,112,120],[780,176,160],[1120,107,160],[1340,160,120]]
	]
	var patrols=["0020","1021","4203","5012","3142","1405","2341","5052","4331","2145","3054","4513","5413","3125","4225","3345","2514","5354"]
	for i in STOPS[stage].size():
		var origin=i*SPAN
		var route=terrain[(i+stage*2)%terrain.size()]
		if is_gallery_sector(i):
			route=route.slice(0,3)+[
				[[1050,158,120],[1330,124,120]],
				[[1040,117,120],[1170,169,120],[1340,145,120]],
				[[1040,131,120],[1200,103,120],[1360,153,120]]][stage]
		for k in route.size():
			var a=route[k]
			ledge(origin+a[0],a[1],a[2],1 if k==1 and i%2==0 else (5 if k==3 and i%3==2 else 0))
		var types=patrols[[0,5,11][stage]+i]
		# Keep sniper posts and stationary shooters on permanent foundations.
		var base_index=platforms.size()-route.size()
		if i>=1 or stage:
			var slot=0 if types[0]!="2" else 2
			if types[slot]!="2" and not (slot==2 and types[3]=="2"):
				var family=[[Decks.LIFT,Decks.PHASE],[Decks.LIFT,Decks.GRID],[Decks.PHASE,Decks.GRID,Decks.LIFT]][stage]
				var travel=Vector2(56,0) if stage==0 else Vector2(30,-32) if stage==2 else Vector2(0,-34)
				decks.install(platforms,base_index+slot,family[(i+1)%family.size()],travel,198,i*28,132)
		for k in types.length():
			var kind=int(types[k])
			var x=origin+[310,560,785,925][k]
			var y=FLOOR_Y
			if kind==2:
				var a=route[mini(k,2)]
				x=origin+a[0]+a[2]-22
				y=a[1]
			if kind==4: y=136
			spawn(x,y,kind)
		if i%2==1 and (tier<3 or i==3): items.append([Vector2(origin+991,211),4])
		if i%3==1: items.append([Vector2(origin+173,211),1])
	ledge(limit+65,166,120,5)
	ledge(limit+250,128,100,1)
	items.append([Vector2(limit+40,211),4])

func spark(pos,color,count,force=2.0):
	for i in count:
		var v = Vector2(randf_range(-force,force),randf_range(-force*1.4,force*.5))
		particles.append([pos,v,randi_range(10,25),color,0])

func blast(pos,big=false):
	sound("boom",1.3 if big else .64)
	shake=maxi(shake,7 if big else 3)
	spark(pos,GOLD,22 if big else 10,3.8)
	for i in (15 if big else 7):
		particles.append([pos+Vector2(randf_range(-9,9),randf_range(-9,9)),Vector2(randf_range(-1,1),randf_range(-1.7,-.2)),randi_range(17,30),RED,1])

func bullet(pos,direction,speed,damage=0,kind=0,source=null):
	shots.append({"p":pos,"v":direction.normalized()*speed,"damage":damage,"kind":kind,"source":source,"time":0,"radius":Balance.radius(kind,tier)})

func center():
	return hero-Vector2(0,10 if low else 19)

func hero_rect():
	return Rect2(hero-Vector2(9,17 if low else 35),Vector2(18,17 if low else 35))

func hit(heavy_hit=false,source=Vector2.ZERO,damage=1):
	if mode=="over" or cleared or training or death or saw.target!=null or saw_safe: return
	if dash>11-ROLL[tier]:
		if dash>=9 and not dash_awarded and not inv:
			perfect_dodge()
		return
	if inv>0: return
	hurt_side=face if not source else (1 if source.x>=hero.x else -1)
	hurt_weight=2 if heavy_hit or damage>1 or shake>=5 else 1
	controls.vibration("damage")
	flair=maxf(0,flair*.54-18)
	last_damage=tick
	reward_chain=0
	hurt=13
	freeze=3
	swing=0
	charge=0
	guard=0
	chain=0
	queued=0
	heavy_queue=0
	counter=0
	lockout=0
	hp=maxi(0,hp-damage)
	test_hits+=1
	inv=[87,63,54,46][tier]
	shake=6
	sound("hurt")
	spark(center(),RED,16)
	if hp>0: return
	if not lab: lives=0 if one_life else lives-1
	if lives<=0: save()
	shots.clear()
	freeze=0
	pending.clear()
	key_buffer.clear()
	guard_buffer=0
	dash_buffer=0
	fire_buffer=0
	saw.buffer=0
	buffer=0
	demise.start(self)

func kill_mob(m,damage,source="blast",dir=Vector2.UP,at=Vector2.ZERO,near=true,cut=-1,credit=null):
	if m.hp<=0 or m.wait>0: return
	if training and training<7: return
	m.hp-=damage
	if damage>0: saw.credit_hit(self,credit)
	m.hit=5
	if source!="pump" or m.hp<=0 or m.get("wet_serial",-1)!=blast_id:
		if source=="pump": m.wet_serial=blast_id
		fluid.impact(self,m,damage,source,dir,at,near,cut)
	if m.hp<=0:
		if not training:
			if tick-last_kill<105: style_gain(44,8)
			last_kill=tick
		score+=100*(m.type+1) if not training else 0
		if m.type==6 or source=="blast": blast(m.p-Vector2(0,19),m.type==6)
		else:
			spark(foe_box(m).get_center(),GOLD if m.type in [3,5] else RED,8)
			if not fluid.option[6]: count_event("intact")
		mobs.erase(m)
	else:
		sound("hit",.45)

func count_event(n):
	stats[n]=stats.get(n,0)+1

func stun(m,frames):
	m.stun=frames
	m.active=0
	m.wind=0
	m.cd=24
	if m.type>=7:
		if m.locked: return
		m.locked=false
		m.beam=0
		m.recover=12

func perfect(m):
	is_just=guard>PARRY[tier]-[5,4,3,3][tier]
	precision=19 if is_just else 0
	if is_just:
		count_event("perfect_guard")
	controls.vibration("perfect" if is_just else "guard")
	guard=0
	guard_cd=0
	counter=38 if is_just else 29
	success=14 if is_just else 10
	failed=0
	style_gain(40,19 if is_just else 10)
	if not training and counter and tick-last_blade<65: reward_point()
	freeze=6 if is_just else 3
	inv=maxi(inv,6)
	shake=4
	sound("clang")
	spark(center(),GOLD if is_just else ICE,33 if is_just else 15,4)
	if is_just: sound("guard",.55)
	if m!=null and m.hp>0:
		if m.attack==0 and m.active>10:
			m.follow=true
		else: stun(m,58 if is_just else 32)
		if abs(m.p.x-hero.x)>1: face=signf(m.p.x-hero.x)
	if training==5: training=6
	count_event("parry")

func attack_index(heavy,direction):
	if counter: return 21 if heavy else 20
	if carry and heavy: return 28
	if dodge_window and not heavy: return 24
	if fire_link and not heavy and not direction.y: return 26
	if heavy and charge>=29: return 11
	if heavy and grounded and combo and direction.y>0: return 25
	if heavy and not grounded and air_chain and direction.y<0: return 27
	if not grounded:
		if heavy:
			if direction.y<0: return 19
			if direction.y>0: return 23 if air_chain else 16
			return 22
		if direction.x and direction.y: return 17 if direction.y<0 else 18
		if direction.y>0: return 15
		if direction.y<0: return 19
		return 14 if air_chain==1 else (22 if air_chain==2 else 13)
	if heavy:
		if direction.y<0: return 9
		if direction.y>0: return 10
		if combo or keys.run: return 12
		return 8
	if direction.x and direction.y: return 17 if direction.y<0 else 18
	if direction.y<0: return 6
	if direction.y>0: return 7
	if keys.run and abs(vel.x)>1: return 4
	return combo

func move_length(n):
	var d=Moves.DATA[n]
	return d[1]+d[2]+d[3]

func blade_frame():
	var d=Moves.DATA[style]
	if age<d[1]: return int(age*2/d[1])
	if age>=d[1]+d[2]: return mini(8,7+int((age-d[1]-d[2])*2/d[3]))
	return 2+roundi(4.0*(age-d[1])/(d[2]-1))

func blade_line(frame):
	var a=Moves.PATHS[style][frame]
	return [hero+Vector2(strike_dir*a[0],a[1]),hero+Vector2(strike_dir*a[2],a[3])]

func cutting():
	var d=Moves.DATA[style]
	return swing and age>=d[1] and age<d[1]+d[2]

func can_cancel():
	if not swing: return true
	var d=Moves.DATA[style]
	return connected and age>=d[1]+int(d[2]*.55) and age<move_length(style) and style not in [3,11,16,21,23,25,27,28]

func select_pose(n):
	var preferred=0
	if keys.duck or low: preferred=1
	elif not grounded or vel.y<0: preferred=2
	elif abs(vel.x)>1.5: preferred=3
	var base=(preferred+int(face!=prev_face)+int(prev_move in [3,8,11,12,16,21,23,25]))%4
	var mask=pose_mask.get(n,0)
	if mask==15: mask=0
	for i in 4:
		if not (mask & (1<<base)) and last_variant.get(n,-1)!=base: break
		base=(base+1)%4
	pose_mask[n]=mask | (1<<base)
	last_variant[n]=base
	prev_move=n
	prev_face=face
	return base

func slash(n):
	blade_credit=saw.attack("heavy" if Moves.DATA[n][4]>=6 else "blade")
	swing_entry=-1
	var follow=tick-previous_move_tick<46
	if n in [20,21]: swing_entry=7
	elif dash or carry: swing_entry=6
	elif fire_link or gun_pose: swing_entry=8
	elif land: swing_entry=10
	elif n==4 or abs(vel.x)>2.7: swing_entry=0
	elif n in [15,16,23]: swing_entry=5
	elif not grounded and follow: swing_entry=4
	elif n in [6,9,19,27]: swing_entry=3
	elif follow and n in [8,11,12,25]: swing_entry=1
	elif follow and prev_move in [8,9,11,12,25,28]: swing_entry=2
	elif follow and n!=prev_move: swing_entry=9
	if swing_entry>=0: count_event("link"+str(swing_entry))
	previous_move_tick=tick
	bridge=0
	gun_pose=0
	draw_timer=0
	variant=select_pose(n)
	if lab:
		move_log.push_front(Moves.DATA[n][0])
		if move_log.size()>3: move_log.pop_back()
	traced[n*4+variant]=true
	style=n
	carry=0
	controls.vibration("heavy" if Moves.DATA[n][4]>=6 else "light")
	if n==24: dodge_window=0
	age=0
	swing=move_length(style)
	struck.clear()
	strike_dir=face
	connected=false
	streak+=1
	chain=swing+14
	queued=0
	heavy_queue=0
	charge=0
	next_style=-1
	loading=0
	recoil=0
	low=false
	dash=0
	if not grounded:
		air_budget-=1
		air_chain=mini(3,air_chain+1)
	combo=(style+1)%4 if style<4 else 0
	if style in [20,21]:
		counter=0
		if training==6: training=7
		count_event("riposte")
	if fire_link:
		style_gain(42,8)
		fire_link=0
		count_event("gunblade")
	count_event(Moves.DATA[style][0])
	sound("fx"+str(style if style<24 else [5,10,2,19,8][style-24]),1.25)
	if style in [3,11,16,21,23,25,27,28] or streak>=7:
		lockout=swing+5

func blade_intersects(box):
	var line=blade_line(blade_frame())
	var area=box.grow(6.0)
	# Separating axes of the segment and the rectangle.
	var half=(line[1]-line[0])*.5
	var mid=line[0]+half-area.get_center()
	var e=area.size*.5
	if abs(mid.x)>e.x+abs(half.x) or abs(mid.y)>e.y+abs(half.y): return false
	return abs(mid.cross(half))<=e.x*abs(half.y)+e.y*abs(half.x)

func foe_box(m):
	if m.type>=7: return Rect2(m.p-Vector2(14,41),Vector2(28,41))
	var extent=[Vector2(17,18),Vector2(21,15),Vector2(14,20),Vector2(18,23),Vector2(15,13),Vector2(24,25),Vector2(24,30)][m.type]
	return Rect2(m.p-Vector2(0,22 if m.type==4 else extent.y)-extent,extent*2)

func connect_blade(m):
	var damage=Moves.DATA[style][4]+(3 if style in [20,21] and is_just else 0)
	var strong=style in [3,8,9,10,11,12,16,20,21,23,24,25,27,28]
	if m.type==3 and m.dir*(hero.x-m.p.x)>0 and not m.stun and not m.shock and style not in [11,12,20,21,25,28]:
		damage*=.32
		sound("clang",.5)
	else:
		if m.stun and style in [20,21]: damage+=3
		if m.type<5 or m.type>=7 or strong:
			if m.tough==0 or style in [11,12,20,21,25,28]:
				stun(m,32 if style==12 else (18 if strong else 10))
		if style in [9,19,14,6] and m.type<5 and m.juggle<3:
			m.vy=-7.7 if style==9 else -4.1
			m.juggle+=1
			m.p.y-=1
		if style in [10,16,23,25]: m.vy=9
		if style==26: m.vx=-strike_dir*3.1
		if style==27: m.vy=-6
		if style==24: m.vx=-strike_dir*1.6
		if style in [2,3,8,11,21,28]: m.vx=strike_dir*(5 if strong else 2)
		if style==7: m.cd+=22
		if style==15: vel.y=-5
		if style==13: vel.y=minf(vel.y,-1.7)
	if not connected:
		style_gain(style,8 if strong else 5)
		last_blade=tick
	if style_recent.count(style)>=3: damage*=.78
	if not grounded and not air_rebate and air_chain>=2 and style_recent.count(style)==1:
		air_budget+=1
		air_rebate=true
	connected=true
	var flight_dir=Vector2(strike_dir,-.32)
	if style in [6,9,14,17,19,27]: flight_dir=Vector2(.42*strike_dir,-1)
	if style in [10,15,16,18,23,25]: flight_dir=Vector2(.33*strike_dir,.82)
	kill_mob(m,damage,"blade",flight_dir.normalized(),Vector2.ZERO,true,-1,blade_credit)
	if m.hp<=0:
		count_event("blade_kill")
		if style in [3,11,12,16,20,21,23,25,27] or (air_chain>=2 and not grounded):
			if not shell_lock and style_recent.count(style)==1 and (air_chain>=2 or style in [20,21,25]):
				give_shell(1,"FINALE")
				shell_lock=132
			else: reward_point()
	spark(foe_box(m).get_center(),GOLD if strong else ICE,21 if strong else 9,3)
	freeze=maxi(freeze,6 if strong else 2)
	shake=6 if strong else 2
	sound("smash" if strong else "hit",.75)

func blade_contact(slam=false):
	if not slam and not cutting(): return
	if slam:
		impact_ring=12
		shake=8
		sound("smash")
		spark(hero,GOLD,27,4)
	var radius=90 if style in [16,23] else 58
	for m in mobs.duplicate():
		if m.wait or struck.has(m) or m.p.x>camera_x+480: continue
		var touches=abs(hero.x-m.p.x)<radius and abs(hero.y-m.p.y)<34 if slam else blade_intersects(foe_box(m))
		if not touches: continue
		struck.append(m)
		connect_blade(m)
	for node in relays.duplicate():
		if blade_intersects(Rect2(node-Vector2.ONE*14,Vector2.ONE*28)):
			blast(node)
			relays.erase(node)
			connected=true
			count_event("seal")
			score+=500
			freeze=4
	if arena and not struck.has("boss") and blade_intersects(Rect2(boss.p-Vector2(51,39),Vector2(102,78))):
		style_gain(style,9)
		last_blade=tick
		count_event("boss_blade")
		hurt_boss(Moves.DATA[style][4],blade_credit)
		connected=true
		struck.append("boss")
		freeze=4
		shake=4
		spark(boss.p,ICE,18)

func hurt_boss(damage,credit=null):
	if cleared or boss.hp<=0: return
	boss.hp-=damage
	if damage>0: saw.credit_hit(self,credit)
	fluid.spray(boss.p,Vector2.LEFT,mini(24,ceili(damage*2.7)),3.6)
	boss.hit=4
	if boss.hp<=0:
		cleared=145
		shots.clear()
		score+=3000*(stage+1)+hp*200
		save()
		flash=8
		blast(boss.p,true)

func axis():
	return Vector2(int(keys.right)-int(keys.left),int(keys.down)-int(keys.up))

func gun_vector(dir):
	if keys.lock and mouse_vector.length()>3: return mouse_vector.normalized()
	if stick.length()>.01: return stick if stick.length()>=1 else stick.normalized()
	return dir if dir else Vector2(face,0)

func gun_side():
	return int(signf(aim.x)) if abs(aim.x)>.04 else face

func collect_ammo():
	if weapon==1: return give_shell(1,"SCORTA")
	return give_shell(CAPACITY,"SCORTA",true)

func give_shell(n,why,pickup=false):
	if training or experiment=="blade": return 0
	var room=(PUMP_RESERVE if weapon==0 else ARC_RESERVE)-reserve
	# Only a pump pickup can put the excess into empty magazine slots.
	var qty=mini(n,room+(CAPACITY-clip if pickup and weapon==0 else 0))
	if qty<=0: return 0
	var stored=mini(room,qty)
	reserve+=stored
	clip+=qty-stored
	if loading and clip==CAPACITY: loading=0
	stats.shells=stats.get("shells",0)+qty
	reward_timer=58
	reward=why+" +"+str(qty)
	sound("take",.55)
	return qty

func reward_point():
	if shell_lock or training: return
	reward_chain+=1
	if reward_chain>=3:
		reward_chain=0
		shell_lock=105
		give_shell(1,"TECNICA")

func style_gain(id,amount):
	if training: return
	var repeats=style_recent.count(id)
	if repeats>=2:
		flair=maxf(0,flair-6)
	else:
		var bonus=1.18 if tick-last_damage>240 else 1.0
		if not grounded: bonus*=1.24
		if id<28 and tick-last_blade<55 and repeats==0: bonus*=1.15
		flair=clampf(flair+amount*bonus*(.27 if repeats else 1.0),0,210)
		if repeats==0: score+=5*int(flair/30)
	style_recent.append(id)
	if style_recent.size()>6: style_recent.pop_front()
	last_hit_tick=tick
	stats.peak=maxi(stats.get("peak",0),int(flair))

func perfect_dodge():
	dash_awarded=true
	dodge_window=31
	dodge_glow=20
	freeze=maxi(4,freeze)
	spark(center(),Color("b690ff"),25,3.8)
	sound("fx54")
	style_gain(41,17)
	reward_point()
	count_event("perfect_dodge")
	if not grounded: count_event("air_dodge")

func shoot():
	if not clip or cd>0: return
	clip-=1
	controls.vibration("fire")
	fire_buffer=0
	loading=0
	cd=Balance.FIRE_DELAY[weapon]
	gun_pose=20
	draw_timer=0
	recoil=13
	blast_id+=1
	shake=maxi(shake,5)
	var dir=aim.normalized()
	kick=-dir*(5.3 if weapon==0 else 2.4)
	var origin=hero+Vector2(7*gun_side(),-10 if low else -22)
	if weapon==1:
		bullet(origin+dir*3,dir,Balance.ARC_SPEED,Balance.ARC_DAMAGE,Balance.REVOLVER)
		shots.back().credit=saw.attack("arc")
		spark(origin+dir*22,ICE,9,2.4)
		sound("arc",1.28)
		count_event("arc_used")
	else:
		var shell_credit=saw.attack("pump")
		for a in Balance.PUMP_SPREAD:
			bullet(origin+dir*3,dir.rotated(a),Balance.PUMP_SPEED,1,Balance.SHOTGUN)
			shots.back().serial=blast_id
			shots.back().credit=shell_credit
		spark(origin+dir*26,GOLD,18,3.2)
		sound("bore",1.24)
		sound("shot",.78)
		count_event("shell_used")

func arc_hit(m,s):
	count_event("arc_connect")
	fire_link=24
	if tick-last_blade<=29: style_gain(43,11)
	spark(s.p,ICE,13,2.8)
	sound("clang",.58)
	if m==null:
		hurt_boss(s.damage,s.get("credit"))
		return
	var front=m.type==3 and m.dir*s.v.x<0 and not m.stun
	if not m.shock and not m.immunity and not m.locked:
		m.shock=Balance.PARALYSIS[m.type]
		m.immunity=m.shock+Balance.RESIST
		stun(m,m.stun)
		m.evade=0
		count_event("shock")
	kill_mob(m,s.damage*(.4 if front else 1.0),"arc",s.v.normalized(),s.p,false,-1,s.get("credit"))
	if m.hp<=0: count_event("arc_kill")

func shotgun_hit(m,s):
	var power=Balance.pellet(s.time*Balance.PUMP_SPEED+3)
	if not power: return
	var boss_target=m==null
	var target=boss if boss_target else m
	if target.get("shell",-1)!=s.serial:
		target.shell=s.serial
		count_event("shot_connect")
		fire_link=22
		if tick-last_blade<=29: style_gain(43,11)
		if s.time<=5:
			freeze=maxi(3,freeze)
			if not boss_target and (m.type not in [3,5,6] or m.stun or (m.type==3 and m.dir*s.v.x>0)):
				if m.wind or m.active: count_event("interrupt")
				stun(m,34)
				m.vx=signf(s.v.x)*3.2
				spark(s.p,GOLD,9,3.4)
	if boss_target:
		hurt_boss(power,s.get("credit"))
	else:
		if m.type==3 and m.dir*s.v.x<0 and not m.stun: power*=.22
		kill_mob(m,power,"pump",s.v.normalized(),s.p,s.time<=5,-1,s.get("credit"))
		if m.hp<=0: count_event("shot_kill")

func move_player():
	var from_pos=hero
	decks.update(platforms,tick)
	var support=decks.support()
	if grounded and support and not support.solid:
		grounded=false
		decks.standing=-1
		grace=6
	for k in ["dash","dash_cd","jet","drop","guard","guard_cd","counter","chain","queued","inv","cd","heavy_queue","hurt","land","failed","success","recoil","lockout","impact_ring","fire_link","guard_buffer","dash_buffer","fire_buffer","dodge_window","dodge_glow","reward_timer","shell_lock","arena_intro","precision","carry","bridge","gun_pose","draw_timer"]:
		if get(k)>0: set(k,get(k)-1)
	if loading:
		loading-=1
		if not loading and reserve and clip<CAPACITY:
			reserve-=1
			clip+=1
			count_event("insert")
			sound("click")
			if reserve and clip<CAPACITY: loading=18
	if swing:
		swing-=1
		age+=1
		if not swing:
			if not connected: combo=0
			if style in [3,8,11,12,21,25,28]: bridge=4
	if chain==0:
		combo=0
		streak=0
	if guard==0 and guard_cd==36-PARRY[tier]:
		failed=12
		sound("click",.55)
	var dir=axis()
	var dx=int(keys.right)-int(keys.left)
	aim=gun_vector(dir)
	aim_hold=keys.lock or stick.length()>0.0
	if aim_hold and not was_independent and not swing and not recoil: draw_timer=5
	if aim_hold: gun_pose=6
	was_independent=aim_hold
	if not swing and not dash and not hurt:
		if dir.x: face=int(dir.x)

	low=keys.duck and grounded and not dash and not swing
	if grounded: grace=6
	else: grace-=1
	if pressed.jump:
		buffer=7
		drop_intent=key_buffer.get("jump",dir).y>0 and grounded
	else: buffer-=1
	if pressed.dodge:
		dash_buffer=6
		dodge_dir=key_buffer.get("dodge",dir)
		if dodge_dir==Vector2.ZERO: dodge_dir=Vector2(face,0)
	if pressed.guard: guard_buffer=8
	if pressed.fire: fire_buffer=9
	if pressed.blade:
		buffered_dir=key_buffer.get("blade",dir)
		queued=10
	if pressed.heavy: heavy_dir=key_buffer.get("heavy",dir)
	key_buffer.clear()
	if keys.heavy and not guard and not hurt:
		if dir and not pressed.heavy: heavy_dir=dir
		charge=mini(54,charge+1)
		if charge==29: sound("guard")
	if not keys.heavy and (charge or pressed.heavy):
		if heavy_queue==0:
			heavy_queue=10
			next_style=attack_index(true,heavy_dir if heavy_dir else dir)
		charge=0
	var free=can_cancel() and not hurt and not lockout
	var defensive=free or (not hurt and swing and lockout==0 and (age>=Moves.DATA[style][1] or Moves.DATA[style][1]<=4))
	var emergency=warning>0 or flight>0
	if dash_buffer and not dash_cd and (emergency or (not guard and defensive)):
		guard=0
		hurt=0
		lockout=0
		if dodge_dir.x: face=int(dodge_dir.x)
		dash_axis=dodge_dir.normalized()
		airborne_dash=not grounded or dodge_dir.y<0
		if grounded and dodge_dir.y>0 and hero.y>=ground_y: dash_axis=Vector2(face,0)
		carry=25
		controls.vibration("dash")
		dash=11
		dash_awarded=false
		dash_dir=face
		dash_cd=COOLDOWN[tier]
		dash_buffer=0
		loading=0
		swing=0
		charge=0
		low=false
		sound("dash")
		count_event("dash")
		if training==3: training=4
	elif guard_buffer and not guard_cd and not dash and defensive:
		swing=0
		loading=0
		charge=0
		guard=PARRY[tier]
		parry_time=guard
		failed=0
		success=0
		guard_cd=36
		guard_buffer=0
		sound("guard")
	if grounded and support and support.solid and not dash: hero+=support.delta
	if dash:
		kick=Vector2.ZERO
		vel=dash_axis*[9.4,9.3,9.1,8.7,8.3,8.0,7.5,6.6,5.1,3.8,2.4][11-dash]
		spark(center(),ICE,2)
	else:
		var speed=.75 if low or charge else (3.45 if keys.run else 2.45)
		if hurt: speed*=.32
		if grounded and support and support.hot: speed*=Decks.SLOW
		if grounded and dx and abs(vel.x)<.2: accel=5
		elif accel>0: accel-=1
		if grounded and not dx and abs(vel.x)>2: brake=5
		elif brake>0: brake-=1
		vel.x=move_toward(clampf(vel.x,-3.45,3.45),dx*speed,.94)
		if free and buffer>0 and drop_intent and grounded and hero.y<ground_y:
			drop=10
			grace=0
			buffer=0
			vel.y=2
			low=false
			if training==2: training=3
		elif free and buffer>0 and not drop_intent and (grace>0 or hops):
			if grace<=0:
				hops=0
				jet=13
				spark(hero,ICE,14)
				sound("jet")
				count_event("double")
			else: sound("jump",.65)
			swing=0
			vel.y=-7.65
			buffer=0
			grace=0
			low=false
		if not keys.jump and vel.y< -3.2 and not swing: vel.y=-3.2
		vel.y=minf(vel.y+.36,8)
	if swing:
		var d=Moves.DATA[style]
		if cutting():
			vel.x=d[5]*strike_dir
			if d[6] and (age==d[1] or style in [15,16,17,18,23]): vel.y=d[6]
			if style in [13,22]: vel.y*=.45
		else:
			vel.x*=.46
			if age<d[1] and style in [15,16,23]: vel.y=0
	vel+=kick
	kick*=.26
	if kick.length()<.05: kick=Vector2.ZERO
	var was_air=not grounded
	var old=hero.y
	hero+=vel
	var ceiling=43
	if stage==TOWER: ceiling=ground_y-(Spire.RISE+28 if zone==2 else 177)
	if hero.y<ceiling:
		hero.y=ceiling
		vel.y=maxf(0,vel.y)
	hero.x=clampf(hero.x,camera_x+17,camera_x+(460 if zone or training or arena or lab else 470))
	grounded=false
	var floor_y=decks.landing(platforms,hero,old,ground_y,drop>0 or (dash>0 and dash_axis.y!=0))
	if hero.y>=floor_y:
		if vel.y>4: spark(hero,Color("d8b099"),6,1.2)
		hero.y=floor_y
		if was_air:
			landing_force=vel.y
			land=8 if vel.y>6 else 5
			if swing and style in [15,16,23]:
				if style!=15: blade_contact(true)
				age=Moves.DATA[style][1]+Moves.DATA[style][2]
				swing=Moves.DATA[style][3]
				lockout=swing
		grounded=true
		air_chain=0
		air_budget=3
		air_rebate=false
		hops=1
		jet=0
		vel.y=0
	hero_step=hero-from_pos
	if lab:
		pass
	elif training:
		lesson()
	elif stage==TOWER:
		Spire.advance(self)
	else:
		var gate=(sector+1)*SPAN-480 if sector<STOPS[stage].size() else limit
		camera_x=minf(gate,maxf(camera_x,hero.x-152))
		if camera_x>=limit and not arena:
			arena=true
			mobs.clear()
			shots.clear()
			var health=[105,132,161][stage]
			boss={"p":Vector2(limit+390,182),"hp":health,"max":health,"hit":0,"cd":76,"cycle":0,"age":0}
			banner=80
			music.pitch_scale=1.27
			sound("nova")
		elif not arena and camera_x>=gate:
			if zone==0:
				zone=1
				hazard=0
				curtain_used=false
				if is_gallery_sector(sector): arena_intro=154
				if sector in [[2],[0,2,4],[1,2,4,5]][stage]:
					relays.append(Vector2(camera_x+359,83))
					if stage>=1: relays.append(Vector2(camera_x+80,84))
				delay=44
				wave=0
				sound("alarm")
			lockdown()
	for item in items.duplicate():
		if item[0].distance_to(center())<25:
			match item[1]:
				4: hp=mini(hp+2,7)
				5: charges=mini(2,charges+1)
				_:
					if not collect_ammo(): continue
			if item[1] in [4,5]: sound("take")
			score+=75
			items.erase(item)
			spark(item[0],ICE,13)
	if hurt or guard: return
	if heavy_queue and dash and dash<=7 and (grounded or air_budget):
		slash(28)
	elif queued and dash and dash<=9 and (grounded or air_budget):
		slash(24 if dodge_window else 5)
	elif dash: return
	elif can_cancel() and not lockout and (grounded or air_budget>0):
		if heavy_queue:
			if heavy_dir.x: face=int(heavy_dir.x)
			slash(next_style)
			heavy_dir=Vector2.ZERO
		elif queued:
			if buffered_dir.x: face=int(buffered_dir.x)
			slash(attack_index(false,buffered_dir))
		elif swing and fire_buffer and cd<=0 and clip and not loading:
			swing=0
			aim=gun_vector(dir)
			shoot()
			count_event("bladegun")
	if swing:
		blade_contact()
		if style in [10,25] and age==Moves.DATA[style][1]+4: blade_contact(true)
		return
	if charge: return
	if fire_buffer and cd<=0 and clip>0: shoot()
	if not loading and not recoil and reserve and clip<CAPACITY and pressed.reload:
		loading=18
		sound("fx52")
	if not clip and pressed.fire and not loading:
		sound("click",.5)
		fire_buffer=0
	if pressed.nova and charges>0 and not training:
		charges-=1
		flash=12
		shake=8
		inv=maxi(inv,38)
		sound("nova")
		var impulse_credit=saw.attack("blast")
		shots.clear()
		for m in mobs.duplicate():
			if m.p.x<camera_x+480 and not m.wait:
				stun(m,25)
				kill_mob(m,2,"blast",(m.p-hero).normalized(),Vector2.ZERO,true,-1,impulse_credit)
		if arena: hurt_boss(5,impulse_credit)

func lesson():
	if training==1 and grounded and hero.y==108: training=2
	if training==4 and combo:
		training=5
		platforms.clear()
		decks.clear()
		spawn(360 if hero.x<240 else 100,228,0,35)
	if training==7 and mobs.is_empty():
		training=8
		delay=96
	if training==8:
		delay-=1
		if delay<=0: new_game()

func lockdown():
	hazard+=1
	if not is_gallery_sector(sector) and stage>0 and sector%2==1 and hazard%184==145: sound("alarm")
	if not is_gallery_sector(sector) and stage>0 and sector%2==1 and hazard%184==0:
		var side=1 if hazard%368==0 else -1
		bullet(Vector2(camera_x+(0 if side>0 else 480),213),Vector2(side,0),4.4,0,9)
	if delay>0:
		delay-=1
		return
	for m in mobs:
		if m.p.x<=camera_x+480 and m.p.x>=camera_x: return
	if curtain or warning or flight: return
	if is_gallery_sector(sector) and wave==1 and stage>0 and not curtain_used:
		begin_curtain()
		return
	var group=STOPS[stage][sector]
	if wave>=group.size()-1:
		if relays: return
		zone=0
		sector+=1
		if sector%3==0: charges=mini(charges+1,2)
		score+=1500
		if tier==0: hp=mini(hp+1,7)
		if sector%2==0: give_shell(1,"ARENA")
		sound("take")
		return
	wave+=1
	var batch=group[wave]
	for i in batch.length():
		var kind=int(batch[i])
		if kind>=7:
			var posts=[Vector2(370,124),Vector2(80,117),Vector2(400,153)]
			if stage==1 and kind==7: posts[stage]=Vector2(380,145)
			if stage==2: posts[stage]=[Vector2(80,131),Vector2(400,153),Vector2(240,103)][kind-7]
			var post=posts[stage]
			spawn(camera_x+post.x,post.y,kind,25)
			mobs.back().cd=16
			continue
		var offset=[406,66,280,130,320][i]
		if abs(hero.x-camera_x-offset)<95: offset=463-offset
		var y=136 if kind==4 else FLOOR_Y
		if kind==2:
			for a in platforms:
				if a.position.x>=camera_x and a.end.x<camera_x+480 and abs(hero.x-a.get_center().x)>90:
					offset=a.get_center().x-camera_x
					y=a.position.y
					break
		spawn(camera_x+offset,y,kind,32+i*13)
	sound("alarm",.6)

# IDs: twin claw, rush, dart, bash, dive, quake, leap, delayed blow,
# mortar, fan, returning saw, skyfall, beam burst, vault, stomp, crossfire.
const PATTERNS=[[0,1,6,7],[7,1,6,14],[2,9,8,10],[3,1,13,5],[4,10,11,9],[7,8,14,5],[12,0,6,15]]
const WIND=[23,31,34,26,34,48,29,44,35,32,36,43,35,39,42,49]
const ACTIVE=[26,30,9,10,34,13,31,11,9,9,10,17,28,30,33,23]
const REACH=[54,30,0,55,29,88,36,62,0,0,0,0,0,38,77,0]
const PINK=[5,7,11,14,15]

func choose_slot(m):
	if training or (lab and lab_index==11): return 0
	var dx=abs(hero.x-m.p.x)
	var high=hero.y<m.p.y-39
	var options_by_type=[
		[0,3,1,2],[0,3,1,2],[1,3,0,2],[0,3,1,2],
		[0,3,1,2],[0,3,1,2],[1,3,0,2]]
	var pref=options_by_type[m.type]
	var k=pref[3 if high else (0 if dx<60 else (1 if dx<106 else 2))]
	if m.type==0 and dx>110 and int(m.base.x)%3==0: k=2
	if m.type==4: k=2 if grounded and abs(vel.x)<1 else (0 if dx<145 else 1)
	if m.type==4 and dx<94 and m.cycle%2: k=3
	if m.type==2 and low: k=2
	if m.type==3 and keys.fire and dx>110: k=1
	if m.type==5: k=1 if dx>154 else (3 if dx<100 and grounded else (0 if dx<62 else 2))
	if m.type==6:
		k=[0,3,2,3][stage] if m.cycle==0 else (1 if dx<62 else (3 if grounded and m.cycle%2 else (2 if high else 0)))
	if m.last_move==k or (tier>0 and m.type!=6 and last_choice[m.type]==k) or (tier>1 and m.cycle%3==2):
		var alternatives=[]
		for n in 4:
			var id=PATTERNS[m.type][n]
			if n==m.last_move or n==k: continue
			if id in [0,3,5,7] and (dx>REACH[id]+10 or high): continue
			alternatives.append(n)
		if alternatives: k=alternatives[(m.cycle+int(m.base.x))%alternatives.size()]
	return k

func begin_attack(m,slot=-1):
	m.slot=choose_slot(m) if slot<0 else slot
	m.last_move=m.slot
	last_choice[m.type]=m.slot
	m.attack=PATTERNS[m.type][m.slot]
	m.cycle+=1
	m.wind=WIND[m.attack]+[10,2,-2,-5][tier]-stage
	m.total=m.wind
	m.duration=ACTIVE[m.attack]
	m.target=center()
	if tier>1 and m.attack in [2,6,8,11,14,15]:
		m.target.x=clampf(m.target.x+vel.x*(tier*4),camera_x+15,camera_x+465)
	m.start=m.p
	m.spent=false
	m.follow=false
	schedule=[40,29,21,15][tier]
	sound("alarm",.36)
	count_event("ai"+str(m.type)+"."+str(m.slot))

func release(m):
	m.active=m.duration
	m.cd=[63,43,30,19][tier]-stage*3
	if m.type==6: m.cd-=9
	var pos=m.p-Vector2(0,22)
	var dir=(m.target-pos).normalized()
	sound("fx"+str(24+m.type*4+m.slot),.85)
	match m.attack:
		2: bullet(pos,dir,4.9,0,0,m)
		5:
			shake=7
			for side in [-1,1]:
				bullet(m.p-Vector2(0,8),Vector2(side,0),3.7,0,9,m)
				spark(m.p+Vector2(side*50,0),VIOLET,24)
		8:
			var delta=m.target-pos
			bullet(pos,Vector2(delta.x/46.0,delta.y/46.0-4.23),1,0,6,m)
			shots.back().v=Vector2(delta.x/46.0,delta.y/46.0-4.23)
		9:
			for a in [-.36,0,.36]: bullet(pos,dir.rotated(a),3.3,0,0,m)
		10: bullet(pos,dir,4.2,0,7,m)
		11:
			for n in [-1,0,1]: bullet(Vector2(m.target.x+n*53,ground_y-185),Vector2.DOWN,4.2,0,9,m)
		15:
			for side in [-1,1]:
				bullet(Vector2(camera_x+(0 if side>0 else 480),m.target.y),Vector2(side,0),3.6,0,9,m)

func active_attack(m):
	var time=m.duration-m.active
	var t=(time+1.0)/m.duration
	m.active-=1
	var id=m.attack
	if id==1:
		m.p.x+=m.dir*6.4
		spark(m.p,GOLD,1)
	if id==4: m.p=m.p.move_toward(m.target+Vector2(0,20),8.1)
	if id in [6,13,14]:
		var goal=clampf(m.target.x+(46*m.dir if id==13 else 0),m.start.x-207,m.start.x+207)
		m.p.x=lerpf(m.start.x,goal,t)
		m.p.y=m.base.y-sin(t*PI)*(117 if id==13 else 78)
		if id==14 and time==m.duration-3:
			spark(m.p,GOLD,26)
			shake=7
	if id==12 and time%10==0:
		var pos=m.p-Vector2(0,23)
		bullet(pos,m.target-pos,4.3,0,0,m)
	if id==0 and time==16:
		m.spent=false
		m.dir=signf(hero.x-m.p.x) if hero.x!=m.p.x else m.dir
	if id in [0,3,7] and time%16<5: m.p.x+=m.dir*2.35
	m.p.x=clampf(m.p.x,camera_x+22,camera_x+458)
	var dist=hero-m.p
	var reach=REACH[id]
	var live=(id!=0 or time%16<7) and (id!=14 or t>.82)
	if live and not m.spent and reach and abs(dist.y)<36 and abs(dist.x)<reach and (id not in [0,3,7] or dist.x*m.dir> -15):
		m.spent=true
		if guard and id not in PINK: perfect(m)
		else: hit(false,m.p,Balance.MELEE[id][tier] if id in Balance.MELEE else 1)
	if m.active==0:
		m.recover=32 if id in [1,4,5,7,14] else 16
		m.tough=0

func update_mobs():
	schedule=maxi(0,schedule-1)
	laser_gap=maxi(0,laser_gap-1)
	update_curtain()
	if death or mode=="over": return
	dispatch_lasers()
	if death: return
	var busy=0
	var leading=null
	for m in mobs:
		if m.type<7 and (m.wind or m.active): busy+=1
		if m.type in [3,5] and abs(hero.x-m.p.x)<170: leading=m
	for m in mobs.duplicate():
		if m.p.x>camera_x+480: continue
		if m.p.x<camera_x-24:
			mobs.erase(m)
			continue
		if m.wait>0:
			m.wait-=1
			continue
		m.time+=1
		m.immunity=maxi(0,m.immunity-1)
		var stunned=m.shock>0
		m.shock=maxi(0,m.shock-1)
		m.evade_cd=maxi(0,m.evade_cd-1)
		m.walk=false
		m.hit=maxi(m.hit-1,0)
		m.tough=maxi(m.tough-1,0)
		if (m.type==2 or m.type>=7) and m.base.y<ground_y: m.vx=0
		if abs(m.vx)>.1:
			m.p.x=clampf(m.p.x+m.vx,camera_x+15,camera_x+465)
			m.vx*=.78
		if not m.active and (m.type!=4 or m.juggle) and (m.p.y<m.base.y or m.vy):
			m.vy+=.38
			m.p.y=minf(m.p.y+m.vy,m.base.y)
			if m.p.y>=m.base.y:
				m.vy=0
				if m.juggle: m.tough=33
				m.juggle=0
			else: continue
		if stunned: continue
		if m.stun:
			m.stun-=1
			if not m.stun: m.tough=24
			continue
		if lab and (not lab_aggro or lab_index in [0,12] or lab_index>=17):
			if m.stun: m.stun-=1
			continue
		if m.type>=7:
			scout_step(m,busy)
			continue
		if m.wind:
			m.wind-=1
			if m.wind==0: release(m)
			continue
		if m.active:
			active_attack(m)
			if death or mode!="play": return
			continue
		if m.recover:
			m.recover-=1
			continue
		var dx=hero.x-m.p.x
		if abs(dx)>3 and (m.type!=3 or m.time%30==0): m.dir=signf(dx)
		m.cd-=1
		if m.evade>0:
			m.evade-=1
			m.walk=true
			m.p.x=clampf(m.p.x-m.dir*2.7,camera_x+24,camera_x+456)
			continue
		if tier and not training and not m.evade_cd and m.type in [0,1,2,4] and abs(dx)>74:
			for shot in shots:
				var diff=m.p-Vector2(0,20)-shot.p
				if shot.damage<=0 or diff.length()>96 or diff.dot(shot.v)<0: continue
				if abs(diff.cross(shot.v.normalized()))>15: continue
				m.react+=1
				if m.react>=[8,5,3,2][tier]:
					m.react=0
					m.evade_cd=[180,139,112,95][tier]
					if m.type==4:
						m.p.y=maxf(ground_y-152,m.p.y-14)
						m.evade=7
					else:
						m.vy=-4.9
						m.vx=m.dir*(2.5 if m.type!=2 else -1.7)
						m.p.y-=1
						m.cd=0
					count_event("evade")
				break
		if (m.type==2 or m.type>=7) and m.base.y<ground_y: m.vx=0
		if m.vy<0: continue
		if m.type==4:
			m.p.y=move_toward(m.p.y,m.base.y+sin((tick+m.base.x)*.047)*31,2.4)
			m.p.x+=m.dir*(1.55 if abs(dx)>160 else -.7)
			m.p.x=clampf(m.p.x,camera_x+25,camera_x+455)
		elif m.type==2:
			if m.base.y==ground_y and abs(dx)<114 and m.cd>0:
				m.walk=true
				m.p.x=clampf(m.p.x-m.dir*1.15,camera_x+24,camera_x+456)
		else:
			if leading!=null and m.type in [0,1] and signf(dx)==signf(hero.x-leading.p.x) and not training:
				m.flank=true
			if m.flank and abs(dx)<5: m.flank=false
			if abs(dx)>35 or m.flank:
				m.walk=true
				m.p.x+=m.dir*[1.9,2,0,1.08,0,.96,1.65][m.type]*[.85,1,1.1,1.22][tier]
		if schedule or busy>=[1,2,2,2][tier] or laser_reserved(): continue
		if m.cd<=0 and abs(dx)<[186,230,392,195,332,300,330][m.type]:
			if (training or (lab and lab_index==11)) and abs(dx)>54: continue
			if not training and m.type==0 and abs(dx)>48 and m.time<96 and int(m.base.x)%2==0: continue
			if leading!=null and m.type in [0,1] and abs(dx)>77 and not training:
				begin_attack(m,2)
			else: begin_attack(m)
			busy+=1

func update_boss():
	boss.age+=1
	boss.hit-=1
	boss.cd-=1
	var t=boss.age
	var phase=boss.hp<boss.max*.5
	boss.p.x=limit+365+sin(t*.025)*38
	if stage==1:
		boss.p.y=119+sin(t*.043)*46
		boss.p.x-=55+cos(t*.025)*55
	if stage==2: boss.p.x-=maxf(0,sin(t*.023))*138
	if abs(hero.x-boss.p.x)<36 and abs(center().y-boss.p.y)<29: hit(false,boss.p,Balance.BOSS_TOUCH[tier])
	if death or mode=="over": return
	if boss.cd==24:
		boss.lock=center()
		sound("alarm",.45)
	if boss.cd>0: return
	var origin=boss.p
	var dir=(boss.get("lock",center())-origin).normalized()
	var cycle=boss.cycle
	boss.cycle+=1
	boss.cd=[78,65,58][stage]-(12 if phase else 0)+[14,0,-6,-12][tier]
	if cycle%5==3:
		for i in 4:
			bullet(Vector2(limit+50+i*119,40),Vector2(.18 if i%2 else -.18,1),3.7,0,9)
		sound("fx54")
		return
	if cycle%5==4:
		for i in [-1,1]: bullet(origin,dir.rotated(i*.18),3.8,0,7)
		sound("fx53")
		return
	match stage:
		0:
			if cycle%3==2:
				for i in 5: bullet(origin,Vector2(-1,-.12*i),2.75)
				bullet(Vector2(origin.x,217),Vector2.LEFT,3.3,0,9)
			else:
				for i in [-1,0,1]: bullet(origin,dir.rotated(i*.22),2.6)
		1:
			if cycle%3==1:
				for i in 7: bullet(Vector2(limit+30+i*70,36),Vector2.DOWN,2.7,0,9 if i%2 else 0)
			else:
				for i in range(-2,3): bullet(origin,dir.rotated(.23*i),2.8)
		2:
			if cycle%2==0:
				for i in 14: bullet(origin,Vector2.RIGHT.rotated(t*.04+TAU*i/14),2.5)
			else:
				for speed in [2.4,3.0,3.7]: bullet(origin,dir,speed)
				bullet(Vector2(origin.x,217),Vector2.LEFT,3.6,0,9)
	sound("bolt")

func update_shots():
	for s in shots.duplicate():
		if cleared: return
		s.time+=1
		if (s.kind==Balance.SHOTGUN and s.time>Balance.PUMP_LIFE) or (s.kind==Balance.REVOLVER and s.time>Balance.ARC_LIFE):
			shots.erase(s)
			continue
		if not s.damage and s.kind==6: s.v.y+=.18
		if not s.damage and s.kind==7 and s.time==43: s.v=-s.v*1.28
		if s.time>155:
			shots.erase(s)
			continue
		s.p+=s.v
		var outside=s.p.x<camera_x-12 or s.p.x>camera_x+492 or s.p.y<camera_y-32 or s.p.y>camera_y+250
		if s.damage==0:
			var sniper=s.kind==Balance.SNIPER
			if guard and s.kind not in [9,Balance.SNIPER] and center().distance_to(s.p)<=29:
				perfect(s.source)
				s.damage=10
				s.kind=4
				s.credit=saw.attack("return")
				var dest=s.p-s.v
				if s.source!=null: dest=s.source.p-Vector2(0,19)
				elif arena: dest=boss.p
				s.v=(dest-s.p).normalized()*9
				count_event("return")
			elif Balance.contact(hero_rect(),hero_step,s):
				shots.erase(s)
				var before=test_hits
				hit(sniper,s.p-s.v,Balance.injury(s.kind,tier))
				if sniper:
					salvo_hit=salvo_hit or before!=test_hits
					salvo_dodge=salvo_dodge or dash>11-ROLL[tier]
					spark(center(),RED if before!=test_hits else ICE,7)
				if death or mode=="over": return
			elif outside: shots.erase(s)
			continue
		if outside:
			shots.erase(s)
			continue
		if arena:
			if abs(s.p.x-boss.p.x)<53 and abs(s.p.y-boss.p.y)<39:
				shots.erase(s)
				spark(s.p,GOLD,4)
				if s.kind==Balance.REVOLVER: arc_hit(null,s)
				elif s.kind==5: shotgun_hit(null,s)
				else: hurt_boss(s.damage,s.get("credit"))
			continue
		for m in mobs:
			if m.wait>0: continue
			if foe_box(m).grow(2).has_point(s.p):
				shots.erase(s)
				spark(s.p,GOLD,4)
				if s.kind==Balance.REVOLVER:
					arc_hit(m,s)
					break
				if s.kind==5:
					shotgun_hit(m,s)
					break
				var damage=s.damage
				if m.type==3 and not m.stun and s.v.x*m.dir<0 and s.kind!=4:
					damage*=.17
					sound("clang",.24)
				elif m.stun or (m.type==3 and s.v.x*m.dir>0) or (m.recover and m.type in [1,4,5]):
					damage*=1.6
				kill_mob(m,damage,"return",s.v.normalized(),s.p,false,-1,s.get("credit"))
				break

func holding_impact():
	if freeze>0:
		freeze-=1
		for k in pressed:
			if pressed[k]:
				pending[k]=true
				if k in ["blade","dodge","heavy","jump"]: key_buffer[k]=axis()
		return true
	for k in pending: pressed[k]=true
	pending.clear()
	return false

func age_particles():
	for a in particles.duplicate():
		a[0]+=a[1]
		if not a[4]: a[1].y+=.12
		a[2]-=1
		if a[2]<=0: particles.erase(a)

func run_saw():
	age_particles()
	shake=maxi(0,shake-1)
	saw.stage(self)
	fluid.step(self)

func boss_collapse():
	if cleared in [136,111,83,60]:
		var place=boss.p+Vector2([-24,0,24][stage],-13)
		fluid.spray(place,Vector2.from_angle(cleared*.6),65,7,2.4)
		foley("rip")
		if fluid.option[6]:
			var k=[136,111,83,60].find(cleared)
			for i in range(k*2,k*2+2):
				var v=Vector2.from_angle(i*PI*.25-PI)*5+Vector2(0,-3)
				if stage==0: v.y-=2
				elif stage==1: v=v.rotated(.6)
				else: v.x*=1.44
				fluid.split(boss.p+v*4,240+stage*8+i,v,1,.1*(i%3-1))
	if cleared==54:
		fluid.spray(boss.p,Vector2.UP,175,9,PI)
		fluid.splash(self,Vector2.LEFT,true)
		foley("burst",1.3)
		shake=10
		notice("CARNEFICE",80,18)

func boss_frame():
	if cleared: return 8+int(cleared<=111)+int(cleared<=83)+int(cleared<=60)
	return (4 if boss.hp<boss.max*.5 else 0)+int(tick/8)%4

func _physics_process(_dt):
	if quitting or audit: return
	clock+=1
	if mode=="play": saw.advance_hud()
	read_input()
	if death:
		demise.advance(self)
		queue_redraw()
		return
	if lab and mode=="play":
		if pressed.reset: room_setup()
		if pressed.diag: lab_data=not lab_data
		if not mobs and not warning and not flight and not curtain and not saw.target:
			lab_respawn+=1
			if lab_respawn>52: room_targets()
	if pressed.full:
		full=not full
		apply_options()
		save()
	if mode!="play":
		handle_menu()
	elif pressed.pause and not cleared:
		menu("pause")
	else:
		if saw.target!=null:
			run_saw()
			queue_redraw()
			return
		if holding_impact():
			queue_redraw()
			return
		if not death and not cleared and saw.try_start(self):
			run_saw()
			queue_redraw()
			return
		tick+=1
		saw_safe=maxi(0,saw_safe-1)
		notice_time=maxi(0,notice_time-1)
		if tick-last_hit_tick>87: flair=maxf(0,flair-.23)
		if tick-last_hit_tick>180: style_recent.clear()
		shake=maxi(0,shake-1)
		flash=maxi(0,flash-1)
		banner=maxi(0,banner-1)
		age_particles()
		if cleared:
			cleared-=1
			if arena: boss_collapse()
			if cleared%15==1: blast(boss.p+Vector2(randi_range(-40,40),randi_range(-30,30)),true)
			if not cleared:
				menu("win" if mission>=0 or stage==TOWER else "clear")
				save()
		else:
			move_player()
			if not cleared and mode=="play":
				if arena: update_boss()
				else: update_mobs()
				if mode=="play" and not death: update_shots()
		if death:
			queue_redraw()
			return
		if fluid.grime and tick%13==0 and not charge and not dash and not guard:
			var point=blade_line(blade_frame())[1] if swing else hero+Vector2(face*25,-14)
			fluid.spray(point,Vector2.DOWN,1,.6)
		fluid.step(self)
	queue_redraw()

func label(s,x,y,color=Color.WHITE,scale_px=1,centered=false):
	if centered: x-=int(s.length()*7*scale_px/2)
	for i in s.length():
		var code=s.unicode_at(i)-32
		if code>0 and code<96:
			draw_texture_rect_region(tex.font,Rect2(x+i*7*scale_px,y,7*scale_px,10*scale_px),Rect2(code*7,0,7,10),color)

func glow(pos,r,c):
	draw_texture_rect(tex.glow,Rect2(pos-Vector2.ONE*r,Vector2.ONE*r*2),false,c)

func panel(x,y,w,h,c=Color("101228ed")):
	draw_colored_polygon(PackedVector2Array([Vector2(x+5,y),Vector2(x+w,y),Vector2(x+w,y+h-5),Vector2(x+w-5,y+h),Vector2(x,y+h),Vector2(x,y+5)]),c)

func sprite(pos,dir,f,mod=Color.WHITE):
	draw_set_transform(pos.round(),0,Vector2(dir,1))
	var id=f
	var beast=(f>=384 and f<860) or (f>=2008 and f<2152)
	var atlas=tex.brood if beast else tex.wounds if f>=6000 else tex.saw if f>=5000 else tex.cylinder if f>=4000 else tex.kinetic if f>=3000 else (tex.duel if f>=1000 else tex.legion)
	if beast: f=f-384 if f<860 else f-2008+476
	elif f>=6000: f-=6000
	elif f>=5000: f-=5000
	elif f>=4000: f-=4000
	elif f>=3000: f-=3000
	elif f>=1000: f-=1000
	draw_texture_rect_region(atlas,Rect2(-64,-84,128,128),Rect2(f%24*128,int(f/24)*128,128,128),mod)
	if not beast and id<6000 and mode=="play" and fluid.grime:
		fluid.armor(self,atlas,id,Vector2(f%24*128,int(f/24)*128),fluid.grime)
	draw_set_transform(Vector2.ZERO)

func mark(pos,unsafe):
	draw_circle(pos,8,INK)
	if unsafe:
		draw_line(pos-Vector2(4,4),pos+Vector2(4,4),VIOLET,3)
		draw_line(pos-Vector2(4,-4),pos+Vector2(4,-4),VIOLET,3)
	else:
		draw_arc(pos,5,0,TAU,5,ICE,2)

func enemy_frame(m):
	var f=int(m.time/(4 if m.walk else 9))%6+(6 if m.walk else 0)
	if m.wind: f=12+m.slot*10+mini(3,int(4*(m.total-m.wind)/m.total))
	elif m.active:
		var elapsed=m.duration-m.active
		f=16+m.slot*10+mini(2,int(3*elapsed/m.duration))
		if m.attack==0: f=16+int((elapsed%16)/6)
	elif m.hit: f=52+mini(3,5-m.hit)
	elif m.stun or m.shock: f=56+int(m.time/4)%4
	elif m.vy and not m.juggle: f=36 if m.vy<0 else 38
	elif m.recover: f=19+m.slot*10+2-mini(2,int(m.recover/6))
	return 384+m.type*68+f

func enemy(m,cam):
	var pos=m.p-cam
	if pos.x>500: return
	if m.wait:
		if m.type>=7 and m.wait<19:
			draw_dashed_line(pos-Vector2(0,26),center()-cam,Color(1,.2,.3,.76),1,5)
		draw_arc(pos-Vector2(0,20),26,0,TAU,8,RED if tick%10<6 else GOLD,2)
		label("!",pos.x-3,pos.y-25)
		return
	if m.shock:
		pos.x+=1 if tick%4<2 else -1
		var hub=pos-Vector2(0,22)
		glow(hub,36,ICE)
		for side in [-1,1]:
			var path=PackedVector2Array()
			for i in 7:
				path.append(hub+Vector2(side*(15+posmod(i*13+tick*5,9)),i*7-22))
			draw_polyline(path,ICE,2)
		draw_arc(hub,25,-PI/2,-PI/2+TAU*m.shock/Balance.PARALYSIS[m.type],18,ICE,1)
	elif m.immunity:
		draw_line(pos+Vector2(-10,5),pos+Vector2(-10+20.0*m.immunity/Balance.RESIST,5),Color("af9ce6"),2)
	if m.type>=7:
		draw_scout(m,cam)
		return
	sprite(pos,m.dir,enemy_frame(m),Color(2.5,2,2) if m.hit>2 else Color.WHITE)
	var top=pos-Vector2(0,[50,45,51,59,43,65,75][m.type])
	if m.hp<m.max or m.type==6:
		draw_line(top-Vector2(15,0),top+Vector2(15,0),INK,4)
		draw_line(top-Vector2(14,0),top+Vector2(28.0*m.hp/m.max-14,0),RED,2)
	if m.type==6: label("REGGENTE",top.x,top.y-14,GOLD,1,true)
	if m.stun and not m.shock: label("***",top.x,top.y-12,GOLD,1,true)
	var src=pos-Vector2(0,23)
	var dest=m.target-cam
	if m.wind:
		var bad=m.attack in PINK
		var tint=VIOLET if bad else ICE
		mark(top-Vector2(0,11),bad)
		draw_arc(src,21+15.0*m.wind/m.total,-PI/2,-PI/2+TAU*(1-float(m.wind)/m.total),20,tint,1)
		match m.attack:
			2,4,9,10,12:
				draw_dashed_line(src,dest,GOLD,1,5)
				draw_arc(dest,8,0,TAU,12,GOLD,1)
			5,7:
				draw_arc(pos,REACH[m.attack],PI,TAU,26,tint,2)
			6,8,13,14:
				var at=Vector2(dest.x,m.base.y-cam.y)
				if m.attack==8: at=dest
				if m.attack==13: at.x+=46*m.dir
				draw_arc(at,76 if m.attack==14 else 19,PI,TAU,22,tint,2)
			11:
				for n in [-1,0,1]: draw_dashed_line(Vector2(dest.x+n*53,ground_y-185-cam.y),Vector2(dest.x+n*53,ground_y-cam.y),VIOLET)
			15: draw_dashed_line(Vector2(0,dest.y),Vector2(480,dest.y),VIOLET,2,6)
			_: draw_dashed_line(pos-Vector2(0,5),pos+Vector2(m.dir*(187 if m.attack==1 else 60),-5),tint,2,6)
	if m.active:
		if m.attack==0 and m.active in range(10,19): mark(top-Vector2(0,11),false)
		if m.attack in [5,14] and m.active<12: draw_arc(pos,85-m.active*4,PI,TAU,18,VIOLET,4)
		if m.attack in [0,3,7]:
			var angle=0 if m.dir==1 else PI
			draw_arc(src,REACH[m.attack],angle-.85,angle+.85,11,VIOLET if m.attack==7 else RED,3)

func pose(name,progress=-1.0,pace=4):
	var data=Moves.FRAMES[name]
	if progress<0: return data[0]+int(tick/pace)%data[1]
	return data[0]+clampi(int(progress*data[1]),0,data[1]-1)

func body_frame():
	if hurt>7: return pose("recoil" if hurt_weight>1 else "hurt",1-(hurt-7)/6.0)
	if hurt: return pose("stun",1-hurt/7.0)
	if swing and swing_entry>=0 and age<mini(2,Moves.DATA[style][1]): return 3180+swing_entry*2+age
	if swing: return 1000+(style*4+variant)*9+blade_frame()+(144 if style==28 else 0)
	if dash:
		var action="boost" if airborne_dash else "dash"
		if dash_axis.y<0: action="rise"
		if dash_axis.y>0: action="plunge"
		return pose(action,1-dash/11.0)
	if guard: return pose("guard",1-float(guard)/PARRY[tier])
	if success: return pose("flick" if is_just else "perfect",1-success/(14.0 if is_just else 10.0))
	if failed: return pose("fail",1-failed/12.0)
	if charge: return pose("charge")
	if loading: return 4102+mini(8,int((18-loading)/2)) if weapon else pose("reload",1-float(loading)/18)
	if draw_timer and not recoil: return pose("draw",1-draw_timer/5.0)
	if gun_pose>0 and gun_pose<=5 and not recoil: return pose("holster",1-gun_pose/5.0)
	if bridge: return 3202+int(bridge<=2)
	if low: return pose("low")
	if jet: return pose("jet",1-jet/13.0)
	if drop: return pose("drop",1-drop/10.0)
	if not grounded: return pose("jump",(vel.y+8)/8) if vel.y<0 else pose("fall",vel.y/8)
	if land: return pose("brace",1-land/8.0) if landing_force>6 else pose("land",1-land/5.0)
	if accel: return pose("start",1-accel/5.0)
	if brake: return pose("stop",1-brake/5.0)
	if abs(vel.x)>.25: return pose("run",-1,2) if keys.run else pose("walk",-1,3)
	if zone or arena or lab or tick-last_blade<140: return pose("watch",-1,7)
	if tick%345<48: return pose("adjust",-1,6)
	return pose("idle",-1,9)

func player(pos):
	var f=body_frame()
	var core=pos-Vector2(0,21)
	if swing and age>=Moves.DATA[style][1]:
		var color=GOLD if Moves.DATA[style][4]>=6 else ICE
		var prev=blade_line(maxi(0,blade_frame()-3))
		for k in range(maxi(0,blade_frame()-2),blade_frame()+1):
			var cur=blade_line(k)
			var points=PackedVector2Array([pos+prev[1]-hero,pos+cur[1]-hero,pos+cur[0]-hero])
			if abs((points[1]-points[0]).cross(points[2]-points[0]))>1:
				draw_colored_polygon(points,Color(color,.24 if cutting() else .09))
				draw_line(points[0],points[1],Color(color,.85),2)
			prev=cur
		glow(pos+prev[1]-hero,19,color)
	if dodge_glow:
		draw_arc(core,56-dodge_glow,0,TAU,13,Color("d393ff"),2)
		for j in [1,2,3]:
			draw_line(core-Vector2(12*dash_dir,j*8-16),core-Vector2(48*dash_dir,j*8-16),Color(.82,.5,1,dodge_glow*.04),2)
	if guard or success:
		glow(core,54,ICE if guard or not is_just else GOLD)
		draw_arc(core,32 if guard else 56-success*2,0,TAU,9,ICE if guard else GOLD,2)
		if success and is_just: draw_arc(core,21+success*1.6,0,TAU,6,GOLD,2)
		if guard: draw_arc(core,29,-PI/2,-PI/2+TAU*guard/PARRY[tier],21,Color.WHITE,2)
	if impact_ring:
		draw_arc(pos,95-impact_ring*6,PI,TAU,24,GOLD,3)
	if dash:
		for j in [3,2,1]: sprite(pos-dash_axis*j*11,face,f,Color(.25,1,1,.48-j*.1))
	if counter or charge>=29: glow(core,38,GOLD)
	var mod=Color(1,1,1,.56) if inv>0 and tick%6<3 else Color.WHITE
	if capture or audit: animation_log[f]=animation_log.get(f,0)+1
	sprite(pos,hurt_side if hurt else face,f,mod)
	if f>=3000 and (draw_timer or bridge or (gun_pose and gun_pose<=5)): return
	if not (death or swing or dash or guard or hurt or charge or loading or ((success or failed) and not recoil)):
		if not (gun_pose or recoil or aim_hold):
			var running=abs(vel.x)>1.3
			var blade_pose=860+(6 if running else 0)+int(tick/(3 if running else 8))%6
			sprite(pos+Vector2(0,10 if low else 0),face,blade_pose,mod)
			return
		var ang=roundi(atan2(aim.y,abs(aim.x))/(PI/16))
		var side=gun_side()
		var gun_frame=(4000 if weapon else 3072)+int(side!=face)*51+(ang+8)*3+(2 if recoil>10 else (1 if recoil>4 else 0))
		sprite(pos+Vector2(0,12 if low else 0),side,gun_frame,mod)
		if capture or audit: animation_log[gun_frame]=animation_log.get(gun_frame,0)+1
		var pivot=pos+Vector2(7*side,-10 if low else -22)
		if recoil>9: glow(pivot+aim.normalized()*26,16,ICE)
		if aim_hold:
			var cursor=pivot+aim.normalized()*64
			draw_arc(cursor,5,0,TAU,13,GOLD,1)
			draw_line(cursor-Vector2(2,0),cursor+Vector2(2,0),Color.WHITE)

func scenery(cam):
	var theme=mini(2,stage)
	var n=str(theme)
	draw_texture(tex["sky"+n],Vector2.ZERO)
	for layer in ["far","mid"]:
		var x=-int(cam.x*(.18 if layer=="far" else .48))%640
		var scroll=posmod(int(cam.y*(.18 if layer=="far" else .45)),270)
		draw_texture(tex[layer+n],Vector2(x,-scroll))
		if scroll: draw_texture(tex[layer+n],Vector2(x,270-scroll))
		draw_texture(tex[layer+n],Vector2(x+640,0))
	for i in range(0,limit+360,387):
		var x=i+95-int(cam.x*.82)
		if x> -156 and x<480:
			draw_texture(tex["props"+n],Vector2(x,134),Color(.82,.78,.88))
	for i in 45:
		var pos=Vector2(posmod(i*193-int(cam.x*.82)-int(tick*(.26+i%3*.25)),480),posmod(43*i+int(tick*(.3+i%4*.2))*(1 if stage==1 else -1),230))
		draw_line(pos,pos+Vector2(1,1),[GOLD,Color.WHITE,RED][theme])
	if stage==TOWER: Spire.backdrop(self,cam)
	for i in range(-1,5):
		var x=i*160-int(cam.x)%160
		draw_texture_rect_region(tex["deck"+n],Rect2(x,ground_y-cam.y,160,52),Rect2(0,0,160,52))
		glow(Vector2(x+90,ground_y-cam.y+35),21,Color(1,.32,.12,.55))
	decks.render(self,platforms,tex["deck"+n],cam)

func world():
	var cam=Vector2(round(camera_x),round(camera_y))
	if shake>0 and fluid.option[5]: cam+=Vector2(randi_range(-2,2),randi_range(-2,2))*fluid.option[5]*.01
	scenery(cam)
	fluid.paint_ground(self,cam)
	for a in items:
		var pos=a[0]-cam+Vector2(0,round(sin(tick*.09+a[0].x)*3))
		if pos.x< -20 or pos.x>500: continue
		var c=[ICE,GOLD,ICE,Color("f897ff"),RED,GOLD][a[1]]
		glow(pos,24,c)
		draw_circle(pos,11,INK)
		draw_arc(pos,9,0,TAU,8,c,2)
		if a[1]==1:
			draw_line(pos+Vector2(-1,4),pos+Vector2(2,-5),GOLD,6)
			draw_line(pos+Vector2(-4,3),pos+Vector2(2,5),Color.WHITE,2)
		else: label("+" if a[1]==4 else "N",pos.x-3,pos.y-5,c)
	for node in relays:
		var at=node-cam
		draw_line(at-Vector2(0,55),at,INK,4)
		glow(at,32,GOLD)
		draw_circle(at,13,INK)
		draw_arc(at,14,tick*.035,tick*.035+TAU,6,GOLD,2)
		draw_texture_rect(tex.icon,Rect2(at-Vector2(11,11),Vector2(22,22)),false)
	if stage!=TOWER and zone and not is_gallery_sector(sector) and stage and sector%2 and hazard%184>=145:
		draw_dashed_line(Vector2(0,213),Vector2(480,213),VIOLET,2,6)
		mark(Vector2(23 if int(hazard/184)%2 else 457,213),true)
	draw_curtain()
	for m in mobs:
		if m!=saw.target:
			enemy(m,cam)
			if not m.wait and not m.locked and not saw.target and saw.fuel>0 and saw.vulnerable(self,m) and not saw.cooldown and m.p.distance_to(hero)<65:
				var p=m.p-cam+Vector2(0,6)
				draw_line(p-Vector2(12,0),p+Vector2(12,0),INK,6)
				for k in range(-9,12,5): draw_line(p+Vector2(k,-2),p+Vector2(k-2,2),GOLD,3)
	if saw.target and not saw.boss_contact and saw.target.hp>0:
		var phase=clampi(int((saw.progress()-.2)*10),0,5)
		var frame=6000+saw.target.type*36+saw.variant*6+phase
		if not fluid.option[6]: frame=384+saw.target.type*68+52+phase%4 if saw.target.type<7 else 2008+(saw.target.type-7)*48+36+phase
		if saw.lethal and saw.progress()>.6 and fluid.option[6]:
			fluid.cut_open(self,saw.victim-cam,saw.target.type,saw.variant,-saw.facing,(saw.progress()-.6)/.15)
		else: sprite(saw.victim-cam,-saw.facing,frame)
	if arena:
		var pos=boss.p-cam
		if not cleared or cleared>54:
			var collapse=Vector2(0,maxi(0,145-cleared)*.105) if cleared else Vector2.ZERO
			draw_texture_rect_region(tex.aberrations,Rect2(pos-Vector2(64,64)+collapse,Vector2(128,128)),Rect2(boss_frame()*128,stage*128,128,128),Color(2.4,1.8,1.8) if boss.hit>0 and not cleared else Color.WHITE)
		glow(pos,47 if boss.cd<18 else 24,ICE if stage==1 else GOLD)
		draw_arc(pos,29,tick*.046,tick*.046+1.6,14,GOLD,2)
		draw_arc(pos,29,PI+tick*.046,PI+tick*.046+1.6,14,GOLD,2)
		if boss.cd<=24 and not cleared:
			var ground_wave=(stage==0 and boss.cycle%3==2) or (stage==2 and boss.cycle%2)
			if boss.cycle%5==3:
				for i in 4:
					var v=Vector2(50+i*119,42)
					mark(v,true)
					draw_dashed_line(v,v+Vector2(34 if i%2 else -34,186),VIOLET)
			elif stage==1 and boss.cycle%3==1 and boss.cycle%5!=4:
				for i in 7:
					mark(Vector2(30+i*70,48),i%2==1)
					draw_dashed_line(Vector2(30+i*70,58),Vector2(30+i*70,224),Color(1,.5,.5,.55))
			else:
				mark(pos-Vector2(0,30),false)
				if ground_wave:
					draw_dashed_line(Vector2(0,217),Vector2(pos.x,217),VIOLET,2,7)
					mark(Vector2(pos.x,217),true)
				if boss.has("lock") and (stage!=2 or ground_wave):
					draw_dashed_line(pos,boss.lock-cam,GOLD,1,6)
	if saw.target:
		var f=saw.variant*24+saw.key()
		sprite(saw.hand-cam,saw.facing,5000+f)
		if audit or capture: execution_log[f]=execution_log.get(f,0)+1
	elif not death and hero.y-cam.y>=114: player(hero-cam)
	for s in shots:
		var pos=s.p-cam
		if s.damage:
			var c=ICE if s.kind==Balance.REVOLVER else [ICE,GOLD,ICE,Color("ff94ff"),Color.WHITE,GOLD][s.kind]
			glow(pos,13,c)
			draw_line(pos-s.v,pos,c,2 if s.kind==5 else 4)
			draw_line(pos-s.v*.8,pos,Color.WHITE,1)
		else:
			if s.kind==Balance.SNIPER:
				var tail=pos-s.v.normalized()*minf(32,s.v.length())
				draw_line(tail,pos,Color("d31952"),s.radius*1.6)
				draw_line(tail,pos,GOLD,3)
				glow(pos,17,RED)
				draw_circle(pos,s.radius,RED)
				draw_circle(pos,s.radius-2,Color.WHITE)
			elif s.kind==9:
				mark(pos,true)
				draw_circle(pos,s.radius,VIOLET)
				draw_line(pos-Vector2.ONE*3,pos+Vector2.ONE*3,Color.WHITE,2)
				draw_line(pos-Vector2(3,-3),pos+Vector2(3,-3),Color.WHITE,2)
				glow(pos,18,VIOLET)
			else:
				if s.kind==7: draw_arc(pos,s.radius+2,tick*.16,tick*.16+4.9,8,GOLD,2)
				if s.kind==6: draw_line(pos-s.v*3,pos,GOLD,3)
				glow(pos,17,ICE)
				draw_circle(pos,s.radius+1,INK)
				draw_circle(pos,s.radius,ICE)
				draw_circle(pos,maxi(1,s.radius-2),Color.WHITE)
	for a in particles:
		var pos=a[0]-cam
		if a[4]:
			var r=a[2]
			if r>13:
				glow(pos,30,RED)
				draw_circle(pos,r*.34,RED)
				draw_circle(pos,r*.25,GOLD)
				draw_circle(pos,r*.17,Color.WHITE)
			else: draw_circle(pos,12-r*.35,Color(.23,.19,.29,r*.052))
		else: draw_line(pos,pos-a[1],a[3],2)
	fluid.paint_air(self,cam)
	if death:
		demise.paint_debris(self,cam)
		demise.paint(self)
		return
	fluid.lens(self)
	if flash: draw_rect(Rect2(0,0,480,270),Color(.7,1,1,flash*.05))
	hud()
	if not saw.target and hero.y-cam.y<114: player(hero-cam)
	laser_overlay(cam)
	if lab: room_debug(cam)

func hud():
	saw.draw_hud(self)
	if notice_time and not lab_data:
		panel(164,222,152,16,INK)
		label(notice_text,240,225,GOLD,1,true)
	panel(6,5,163,32)
	draw_texture_rect_region(tex.legion,Rect2(10,8,31,25),Rect2(47,128*9+37,31,25))
	panel(5,34,204 if difficulty==IMPOSSIBLE else 174,14,INK)
	label("CARICA" if loading else "RIS. %d"%reserve,61 if one_life else 47,36,ICE if reserve else GOLD)
	label(LEVELS[difficulty],118 if one_life else 104,36,GOLD)
	if lab: label("SALA",13,36,ICE)
	elif one_life: label("EXTRA 0",8,36,RED)
	else: label("x%d"%lives,16,36,GOLD)
	for i in 7:
		panel(48+i*16,10,15,9,ICE if hp>i else Color("503449"))
	for i in CAPACITY:
		var x=50+i*13
		draw_line(Vector2(x,22),Vector2(x,29),GOLD if i<clip else Color("534158"),6)
		draw_line(Vector2(x-4,30),Vector2(x+4,30),Color.WHITE if i<clip else Color("725360"),2)
	if flair>0 or reward_timer:
		panel(374,39,100,21)
		var rank=mini(6,int(flair/30))
		label(RANKS[rank],381,44,GOLD if rank>=4 else ICE)
		draw_line(Vector2(405,49),Vector2(465,49),Color("504662"),4)
		draw_line(Vector2(405,49),Vector2(405+2*(flair-rank*30),49),GOLD,4)
		if reward_timer:
			panel(374,60,100,15,INK)
			label(reward,387,62,GOLD)
	label(("R" if weapon else "P")+" N%d"%charges,131,22,ICE if weapon else GOLD)
	panel(344,5,130,32)
	label("SCORE  %08d"%score,357,9,GOLD)
	label("BEST   %08d"%maxi(score,best),357,22)
	if arena:
		panel(176,5,161,32)
		label(CHIEFS[stage],256,9,RED,1,true)
		draw_line(Vector2(186,26),Vector2(327,26),Color("4a3041"),5)
		draw_line(Vector2(186,26),Vector2(186+141*maxf(0,float(boss.hp)/boss.max),26),RED,5)
	else:
		panel(185,8,141,21)
		label("0%d"%[stage+1],192,13,GOLD)
		draw_line(Vector2(214,18),Vector2(313,18),Color("63516b"),3)
		var progress=(sector+float(wave)/2)/Spire.ROUTES.size() if stage==TOWER else camera_x/limit
		draw_circle(Vector2(214+99*progress,18),3,ICE)
	if stage==TOWER:
		if not warning and not result_time:
			panel(169,36,173,17)
			var title="SALI   /   SU + SCATTO" if zone==2 else Spire.ROUTES[sector][0]+"  /  %d-2"%maxi(1,wave)
			label(title,255,39,ICE if zone==2 else GOLD,1,true)
		if banner>100: label(NAMES[stage],240,66,GOLD,2,true)
	elif zone==1:
		var group=STOPS[stage][sector]
		if arena_intro or curtain:
			panel(56,58,368,16)
			label("SALTA E SCATTA ATTRAVERSO IL MURO ROSA" if curtain else ["SCATTA VIA DAL MIRINO DORATO","TRE TACCHE   SALVE CADENZATE","PRISMA   UNA SCHIVATA PER TUTTA LA SALVA"][stage],240,61,GOLD,1,true)
		elif relays:
			panel(120,58,240,16)
			label("SPEZZA I NUCLEI CON LA LAMA  x%d"%relays.size(),240,61,GOLD,1,true)
		panel(152,39,176,17)
		label(group[0]+"  /  %d-%d"%[maxi(1,wave),group.size()-1],240,42,GOLD,1,true)
		for y in range(79,222,16): draw_line(Vector2(478,y),Vector2(478,y+8),RED,3)
	elif banner>0:
		panel(89,52,302,31)
		label("ALLARME  //  "+CHIEFS[stage] if arena else "0%d  /  "%(stage+1)+NAMES[stage],240,58,GOLD,2,true)
	panel(4,242,472,24)
	if lab:
		label(controls.hint("reset")+" RIPRISTINA   "+controls.hint("diag")+" DATI   "+controls.hint("pause")+" SALA   "+(Moves.DATA[style][0] if swing else LAB_CHOICES[lab_index]),240,249,GOLD,1,true)
	elif training:
		var hints=["","DOPPIO SALTO   "+controls.hint("jump")+" X2 SULLA PEDANA","SCENDI   "+controls.hint("down")+" + "+controls.hint("jump"),"SCHIVATA   "+controls.hint("dodge"),"LAMA   "+controls.hint("blade")+" A TERRA","PARRY   "+controls.hint("guard")+" AL CONTATTO","CONTRATTACCA   "+controls.hint("blade"),"FINISCI IL BERSAGLIO","PRONTO  //  MISSIONE IN ARRIVO"]
		label(hints[training],240,249,GOLD,1,true)
	else:
		label("SCATTO",14,249,ICE if not dash_cd else Color.GRAY)
		draw_line(Vector2(60,254),Vector2(60+56*(1-float(dash_cd)/COOLDOWN[tier]),254),ICE,4)
		label("PARRY",132,249,ICE if not guard_cd else Color.GRAY)
		draw_line(Vector2(174,254),Vector2(174+56*(1-guard_cd/36.0),254),ICE,4)
		label("RIPOSTA" if counter else ("SCARTO!" if dodge_window else (Moves.DATA[style][0] if swing else ("CARICA %d%%"%mini(100,int(charge*100/29)) if charge else ("JET PRONTO" if hops else "JET --")))),245,249,GOLD)
		label("BOSS" if arena else ("PIANO" if stage==TOWER else "ZONA")+" %02d/%02d"%[mini(sector+1,STOPS[stage].size()),STOPS[stage].size()],378,249)

	if cleared and (stage==TOWER or cleared<=54):
		panel(83,102,314,42)
		label("SETTORE LIBERATO",240,112,GOLD,2,true)

func choices(x,y,w):
	var opts=options()
	for i in opts.size():
		var yy=y+i*21
		panel(x,yy,w,18,GOLD if idx==i else Color("13162bf5"))
		label(("> " if idx==i else "  ")+opts[i],x+7,yy+4,INK if idx==i else Color.WHITE)

func brief():
	panel(34,19,412,232,Color("101228fa"))
	var step={"route":1,"difficulty":2,"weapon":3}[mode]
	var title=["MISSIONE","DIFFICOLTA","ARMA"][step-1]
	label("0%d / 03"%step,52,40,GOLD)
	label(title,240,34,ICE,2,true)
	for i in 3:
		draw_line(Vector2(51+i*128,62),Vector2(171+i*128,62),GOLD if i<step else Color("423353"),2)
	if step==1:
		choices(52,78,149)
		var theme=mini(2,maxi(0,idx-1))
		var rect=Rect2(212,78,216,101)
		for layer in ["sky","far","mid"]:
			draw_texture_rect_region(tex[layer+str(theme)],rect,Rect2(0,12,460,215))
		if idx==4:
			for i in 4:
				var pos=Vector2(217+i%2*124,156-i*22)
				draw_texture_rect_region(tex.deck2,Rect2(pos,Vector2(80,14)),Rect2(0,58,158,28))
				draw_line(pos,pos+Vector2(80,0),ICE if i%2 else VIOLET,1)
			sprite(Vector2(258,155),1,pose("watch"))
			sprite(Vector2(385,134),-1,2008+12)
		elif idx>0: draw_texture_rect_region(tex.aberrations,Rect2(258,64,128,128),Rect2(0,theme*128,128,128))
		else:
			sprite(Vector2(275,153),1,pose("watch"))
			sprite(Vector2(359,153),-1,384+6*68)
		draw_rect(rect,Color("79618a"),false,1)
		for j in 2: label(ROUTE_TEXT[idx][j].to_upper(),240,188+j*14,Color.WHITE if not j else ICE,1,true)
	else:
		label(options_route(),240,71,GOLD,1,true)
		if step==2:
			choices(150,85,180)
			label(["PIU TEMPO PER REAGIRE","RITMO SERRATO E ATTACCHI COORDINATI","MENO PAUSE E PIU AGGUATI","PARRY DI 7 FRAME E DANNI CRITICI","COME INCUBO. ALLA PRIMA MORTE LA PARTITA FINISCE."][idx],240,193,RED if idx==IMPOSSIBLE else ICE,1,true)
			label("RECORD  %08d"%level_record(idx),240,207,GOLD,1,true)
		else:
			choices(66,111,160)
			var tint=ICE if idx else GOLD
			var gun=4024 if idx else 3096
			draw_set_transform(Vector2(305,127),0,Vector2(2,2))
			draw_texture_rect_region(tex.cylinder if idx else tex.kinetic,Rect2(-21,-14,62,32),Rect2((gun%1000)%24*128+43,int((gun%1000)/24)*128+48,62,32))
			draw_set_transform(Vector2.ZERO)
			label(("PRECISIONE   /   PARALISI" if idx else "IMPATTO   /   DISTANZA BREVE"),240,169,tint,1,true)
			label(("1 COLPO   0.87 S   BOSS IMMUNI ALLA PARALISI" if idx else "9 PALLINI   0.48 S   RESPINTA DA VICINO"),240,188,Color.WHITE,1,true)
			if not idx: label("SCORTA +%d   /   RISERVA MAX %d"%[CAPACITY,PUMP_RESERVE],240,204,GOLD,1,true)
	label(accept_hint()+("  INIZIA" if step==3 else "  AVANTI")+"       "+back_hint()+"  INDIETRO",240,224,GOLD,1,true)

func options_route():
	var route="CAMPAGNA" if not route_choice else NAMES[route_choice-1]
	return route+("   /   "+LEVELS[difficulty] if mode=="weapon" else "")

func _draw():
	if sheet_check>=0:
		draw_rect(Rect2(0,0,480,270),INK)
		label("TAGLIO   /   QUATTRO GUARDIE",240,9,GOLD,1,true)
		for j in 4:
			for k in 3:
				sprite(Vector2(51+j*119,84+k*77),1,1000+j*9+[1,4,8][k])
		return
	if mode in ["play","pause","labmenu"] or (mode in ["settings","help","splatter"] and previous in ["pause","labmenu"]):
		world()
		if mode=="play":
			if device_time and not death: label(device_message,240,74,ICE,1,true)
			return
		draw_rect(Rect2(0,0,480,270),Color(.025,.025,.09,.67))
	else:
		draw_texture_rect(tex.bastion,Rect2(0,0,480,270),false)
		for i in 28:
			var pos=Vector2(posmod(i*79+clock/3,480),posmod(61*i-clock/2,270))
			draw_line(pos,pos+Vector2(1,1),GOLD)
	if mode=="splatter":
		effects_ui()
		return
	if mode=="labmenu":
		draw_room_menu()
		return
	if mode in ["route","difficulty","weapon"]:
		brief()
		return
	if device_time: label(device_message,240,2,ICE,1,true)
	if mode=="home":
		draw_rect(Rect2(0,0,480,270),Color(.32,.01,.04,.22))
		for point in [Vector2(224,-31),Vector2(-56,82),Vector2(390,191),Vector2(409,-37)]:
			draw_texture_rect_region(tex.lens,Rect2(point,Vector2(140,140)),Rect2(0,0,128,128),Color(1,1,1,.54*fluid.option[0]*.01))
		draw_texture(tex.logo,Vector2(25,-3))
		draw_texture(tex.masthead,Vector2(21,97))
		if fluid.option[0]:
			for i in 4:
				var pos=Vector2(203+7*i,115)
				var dy=posmod(clock+44*i,178)
				if dy<87:
					var v=pos+Vector2(0,dy*.54)
					draw_line(pos,v,Color("94142d"),1)
					draw_circle(v,2,RED)
		panel(292,227,177,37,INK)
		label("DEVELOP  1.1.0-D2",380,232,ICE,1,true)
		label("RECORD  %08d"%best,324,250,GOLD)
		choices(27,126,166)
		label(accept_hint()+"   CONFERMA",29,255,Color("abbad0"))
		return
	if mode=="moves":
		panel(42,14,396,244)
		var instructions=["L","L L","L L L","L L L L","CORSA + L","SCHIVATA + L","SU + L","GIU + L","P","SU + P","GIU + P","TIENI P 0,5 S E RILASCIA","L, POI P OPPURE CORSA + P","IN ARIA  L","IN ARIA  L L","IN ARIA  GIU + L","IN ARIA  GIU + P","IN ARIA  DIAGONALE ALTA + L","IN ARIA  DIAGONALE BASSA + L","IN ARIA  SU + L O SU + P","PARRY, POI L","PARRY, POI P","IN ARIA  P OPPURE L L L","IN ARIA  L, POI GIU + P","SCHIVATA PERFETTA, POI L","A TERRA  L, POI GIU + P","SPARO A SEGNO, POI L","IN ARIA  L, POI SU + P","SCHIVATA, POI P"]
		label("TECNICHE   %02d / 30"%(idx+1),240,25,GOLD,1,true)
		if idx==Moves.DATA.size():
			label("MOTOSEGA",240,42,RED,2,true)
			sprite(Vector2(214,137),1,5000+int(clock/3)%144)
			label(controls.hint("saw")+"   /   SUL BERSAGLIO DORATO",240,163,Color.WHITE,1,true)
			label("PARRY O PARALISI   >   ESECUZIONE",240,182,ICE,1,true)
			label("1 CARICA   /   RICARICA CON I COLPI",240,202,GOLD,1,true)
			label("<  CAMBIA  >           "+back_hint()+"  INDIETRO",240,231,Color.WHITE,1,true)
			return
		label(Moves.DATA[idx][0],240,42,ICE,2,true)
		sprite(Vector2(230,136),1,1000+(idx*4+int(clock/60)%4)*9+mini(8,int(clock/5)%12)+(144 if idx==28 else 0))
		label(instructions[idx],240,171,Color.WHITE,1,true)
		label("L LEGGERO ("+controls.hint("blade")+")    P PESANTE ("+controls.hint("heavy")+")",240,188,ICE,1,true)
		label("AVVIO %02d   ATTIVO %02d   RECUPERO %02d"%Moves.DATA[idx].slice(1,4),240,207,GOLD,1,true)
		label("<  CAMBIA  >           "+back_hint()+"  INDIETRO",240,231,Color.WHITE,1,true)
		return
	if mode=="guide":
		panel(48,29,384,215)
		var roles=["ASSALTATORE","BERSERKER","TIRATORE","CORAZZATO","PREDATORE AEREO","DEMOLITORE","MINI-BOSS","CECCHINO","RAFFICA","IMPULSI"]
		var cue=["ARTIGLI ALZATI. ASPETTA LO SCATTO.","LA SCIA A TERRA ANTICIPA LA CARICA.","IL MIRINO SI FERMA PRIMA DEL TIRO.","LA PIASTRA RESPINGE I COLPI FRONTALI.","IL RETICOLO SEGNA IL PUNTO DI PICCHIATA.","BRACCIA ALTE E CROCE ROSA. SALTA.","RAFFICHE, SALTI E FUOCO INCROCIATO.","UNA TACCA. IL LASER ROSSO SEGUE LA MIRA.","TRE TACCHE. TRE AGGANCI IN SEQUENZA.","ANELLO VIOLA. SALVE SINCRONIZZATE."]
		var weak=["LA LAMA INTERROMPE IL SUO AFFONDO.","SCHIVA E COLPISCI QUANDO SI FERMA.","RIMANDA IL DARDO CON UN PARRY.","PASSAGLI DIETRO O USA LA RIPOSTA.","COLPISCILO AL TERMINE DEL TUFFO.","COLPISCI DOPO L'ONDA. NIENTE PARRY.","PARRY SUL DOPPIO COLPO, POI RIPOSTA.","ESCI DALLA LINEA AL SEGNALE DORATO.","UNA SCHIVATA PER OGNI AGGANCIO.","SCATTA TRA LE TRAIETTORIE FISSE."]
		label("BESTIARIO   %02d / 10"%(idx+1),240,45,GOLD,1,true)
		sprite(Vector2(240,136),1,384+idx*68+12+int(clock/80)%4*10+int(clock/8)%10 if idx<7 else 2008+(idx-7)*48+int(clock/6)%36)
		label(FOES[idx]+"   /   "+roles[idx],240,146,GOLD,1,true)
		label(cue[idx],240,167,Color.WHITE,1,true)
		label(weak[idx],240,184,ICE,1,true)
		label("<  CAMBIA  >           "+back_hint()+"  INDIETRO",240,214,Color.WHITE,1,true)
		return
	if mode=="help":
		draw_bindings()
		return
	panel(95,34,290,210)
	var title={"pause":"PAUSA","settings":"IMPOSTAZIONI","over":"GAME OVER","win":"VITTORIA","clear":"MISSIONE COMPIUTA"}[mode]
	label(title,240,59,GOLD,2,true)
	if mode in ["win","over","clear"]:
		label({"win":(NAMES[stage] if mission>=0 else "LA GUGLIA E' LIBERA"),"clear":NAMES[stage],"over":("VITA ESAURITA" if one_life else "SEGNALE PERDUTO")}[mode],240,92,ICE,1,true)
		label("PUNTI  %08d"%score,240,111,Color.WHITE,1,true)
		label(LEVELS[difficulty]+"  /  RECORD %08d"%level_record(difficulty),240,126,GOLD,1,true)
		choices(147,150,186)
	else:
		choices(147,85,186)
		label(back_hint()+"   INDIETRO",240,219,ICE,1,true)

func pilot():
	tests+=1
	if mode=="play" and stage==TOWER:
		var y=hero.y-camera_y
		if hero.y>ground_y+.01 or y<26 or y>244 or hero.x<17 or hero.x>460:
			print("FAIL tower bounds ",hero," camera ",camera_y," floor ",ground_y)
			failures+=1
		if sector and camera_y<0: count_event("vertical_ticks")
	stick=Vector2.ZERO
	for k in keys: keys[k]=false
	if death: return
	if mode=="over" and one_life:
		print("END over ",LEVELS[difficulty]," stage=",stage," lives=",lives," hp=",hp," hits=",test_hits," frames=",tests)
		finish(0 if not lives and not hp and not failures else 1)
		return
	if mode in ["clear","over"]: keys.ok=tests%2==1
	if mode=="play":
		keys.fire=false
		var nearest=null
		var distance=500
		var danger=false
		var evade=false
		for m in mobs:
			if m.p.x>camera_x+480 or m.wait: continue
			var d=hero.distance_to(m.p)
			if d<distance and (zone or m.p.x>hero.x-42):
				distance=d
				nearest=m
			if m.type>=7:
				if m.locked and warning==5: evade=true
				continue
			if m.wind>0 and m.wind<3 and d<72 and m.attack!=2:
				if m.attack in PINK: evade=true
				else: danger=true
			if m.active and d<49 and m.attack in [1,4,6,13]: danger=true
			if m.active and d<59 and m.attack==0 and m.active in [11,12]: danger=true
		for s in shots:
			if s.damage==0 and s.p.distance_to(center())<35:
				if s.kind in [9,Balance.SNIPER]: evade=true
				else: danger=true
		var target=hero+Vector2(190,0)
		if arena: target=boss.p
		elif nearest!=null: target=nearest.p
		var dx=target.x-hero.x
		var gap=abs(dx)
		if arena:
			keys.right=dx>0 and (face<0 or gap>61)
			keys.left=dx<0 or (gap<49 and hero.x>camera_x+45)
			keys.jump=(tick%83<25 and boss.p.y<150) or (hero.y>boss.p.y+75 and tick%33<22)
			if grounded and hero.y<boss.p.y-14:
				keys.down=true
				keys.jump=true
			keys.nova=boss.age%185==133
		elif zone==0 or nearest!=null:
			keys.right=dx>0 and (gap>32 or face<0)
			keys.left=dx<0 and (gap>32 or face>0)
			keys.blade=distance<54 and tick%5==1
			if nearest!=null and nearest.type==3 and distance<56: keys.heavy=tick%23<4
			if hero.y>target.y+35 and gap<128:
				keys.jump=tick%30<23
				if hero.y>target.y+86 and gap<26: keys.up=true
			if hero.y<target.y-35 and grounded and gap<110:
				keys.down=true
				keys.jump=true
			if zone and wave>=2 and tick%163==0 and distance<96: keys.nova=true
		if stage==TOWER and zone==2:
			for k in keys: keys[k]=false
			keys.left=hero.x>250
			keys.right=hero.x<230
			keys.up=true
			keys.jump=tick%29<24
			keys.dodge=hero.y<ground_y-105 and dash_cd==0
		if zone and nearest==null and relays:
			var dest=relays[0]
			keys.right=hero.x<dest.x-12
			keys.left=hero.x>dest.x+12
			keys.jump=tick%25<20
			keys.blade=abs(hero.x-dest.x)<32 and hero.y<142 and tick%4==0

		if arena:
			keys.blade=gap<88 and tick%6==0
		if distance<56 and nearest!=null and nearest.type>=5: keys.nova=tick%45==1
		keys.guard=danger and not guard_cd
		keys.dodge=(evade or (danger and guard_cd>10)) and not dash_cd
		if counter and distance<88: keys.blade=true
		var close=(distance<60 and nearest!=null) or (arena and gap<85)
		keys.fire=close and tick%61==0 and not cd and clip>0
		keys.reload=not close and reserve>0 and clip<4 and not loading
		if not without_saw and experiment not in ["blade","gun"] and nearest!=null and saw.target==null and not saw.cooldown and distance<58 and saw.fuel>0:
			keys.saw=saw.vulnerable(self,nearest) and tick%3==0
		if experiment=="blade":
			keys.fire=false
			keys.reload=false
			keys.nova=false
		if experiment=="gun":
			keys.blade=false
			keys.heavy=false
			keys.nova=false
			keys.fire=close and tick%2==0 and clip>0 and cd==0
			keys.reload=clip==0 and reserve>0
		if curtain:
			for k in keys: keys[k]=false
			stick=Vector2.ZERO
			keys.jump=curtain in range(4,45) or curtain in range(47,77)
			var to_wall=wall_x()+camera_x-hero.x
			if curtain<=66 and abs(to_wall)<30:
				keys.left=curtain_side>0
				keys.right=curtain_side<0
				keys.dodge=true
		if experiment=="noguard": keys.guard=false
		if experiment=="nodash": keys.dodge=false
		if capture and saw.target and saw.key()==14 and not stats.has("live_saw"):
			stats.live_saw=1
			snapshot("live-saw")
		if capture and fluid.glass and not stats.has("live_lens"):
			stats.live_lens=1
			snapshot("live-lens")
		if capture and stage==TOWER:
			var slug="piano%d"%sector
			if wave==1 and zone==1 and mobs and not mobs[0].wait and not stats.has(slug):
				stats[slug]=1
				snapshot(slug)
			if zone==2 and hero.y<ground_y-155 and not stats.has("rise"):
				stats.rise=1
				snapshot("rise")
		if capture and warning and volley.size()>1 and warning==9 and not stats.has("synced"):
			stats.synced=1
			snapshot("sync")
		if capture and zone and is_gallery_sector(sector):
			var tracking=0
			for enemy_unit in mobs:
				if enemy_unit.type>=7 and (enemy_unit.wind or (enemy_unit.wait>0 and enemy_unit.wait<19)): tracking+=1
				if enemy_unit.type>=7 and enemy_unit.beam and not stats.has("photo"+str(enemy_unit.type)):
					stats["photo"+str(enemy_unit.type)]=1
					snapshot("beam"+str(enemy_unit.type))
			if tracking>=3 and not stats.has("triple"):
				stats.triple=1
				snapshot("prisma")
			if curtain==40: snapshot("muro"+str(stage))
		if capture and (tick in [140,467,780,1150] or (arena and boss.age==117)):
			snapshot("s%d_%d"%[stage,tick])
		if capture and stage==2 and swing==11 and style==20 and not stats.has("blade_photo"):
			stats.blade_photo=1
			snapshot("riposta")
		if capture and stage==1 and not stats.has("regent"):
			for m in mobs:
				if m.type==6 and m.wind==15:
					stats.regent=1
					snapshot("reggente")
		if capture and stage==0 and guard==3 and not stats.has("photo"):
			stats.photo=1
			snapshot("parry")
	if "--realtime" in OS.get_cmdline_user_args() and tests==1201:
		print("BENCHMARK frames=",Engine.get_frames_drawn()," ms=",Time.get_ticks_msec()-start_ms)
		finish()
	if tests%1200==0: print("FPS=",Engine.get_frames_per_second()," wave=",wave," zone=",zone)
	if tests%600==0: print("TEST frame=",tests," stage=",stage," x=",hero.x," hp=",hp," lives=",lives," hits=",test_hits," boss=",boss.get("hp",0)," sector=",sector," mobs=",mobs.size()," heroY=",hero.y)
	if mode=="over" and keys.ok: count_event("retry")
	if experiment=="gun" and tests==3600:
		print("GUN CONTROL stage=",stage," sector=",sector," shells=",clip," reserve=",reserve," stats=",stats)
		finish()
		return
	if mode=="win" or tests>58000:
		print("CARNAGE used=",saw.used," finished=",saw.finished," lens=",fluid.stains_seen," peak=",fluid.peak)
		if capture: print("RENDERED ",animation_log.keys())
		print("STATS ",stats," VARIANTS ",traced.size())
		print("END ",mode," stage=",stage," score=",score," hits=",test_hits," frames=",tests," elapsed_ms=",Time.get_ticks_msec()-start_ms)
		finish(0 if mode=="win" and not failures else 1)

func snapshot(n):
	queue_redraw()
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(OS.get_executable_path().get_base_dir()+"/"+n+".png")

var failures = 0
func verify(condition,desc):
	print("PASS " if condition else "FAIL ",desc)
	if not condition: failures+=1

func checks():
	var license_file=FileAccess.open(OS.get_executable_path().get_base_dir()+"/LICENZE-GODOT.txt",FileAccess.WRITE)
	if license_file:
		license_file.store_line(Engine.get_license_text())
		for entry in Engine.get_copyright_info():
			license_file.store_line(entry.name)
			for part in entry.parts:
				license_file.store_line(str(part.copyright)+" "+part.license)
		var licenses=Engine.get_license_info()
		for n in licenses: license_file.store_line(n+"\n"+licenses[n])
		license_file.close()
	read_input()
	for k in keys:
		keys[k]=false
		pressed[k]=false
	pressed.ok=true
	for step in 4: handle_menu()
	verify(mode=="play" and lives==3,"menu start")
	hero=Vector2(300,228)
	keys.jump=true
	pressed.jump=true
	move_player()
	pressed.jump=false
	for i in 45: move_player()
	verify(grounded and hero.y==173,"jump and platform")
	keys.jump=false
	keys.right=true
	keys.run=true
	for i in 60: move_player()
	verify(grounded and hero.y==228 and hero.x>480,"running off ledge")
	keys.right=false
	keys.duck=true
	move_player()
	inv=0
	bullet(hero-Vector2(0,21),Vector2.RIGHT,1)
	update_shots()
	verify(hp==7,"crouch dodge")
	keys.duck=false
	move_player()
	update_shots()
	hit()
	verify(hp==6 and inv>0,"damage and immunity")
	menu("pause")
	pressed.ok=true
	handle_menu()
	verify(mode=="play","pause resume")
	inv=0
	hp=1
	hit()
	verify(lives==2 and not hp and death,"life spent at impact")
	for i in demise.RESPAWN_FRAMES: demise.advance(self)
	verify(not death and hp==7 and inv==145,"respawn")
	lives=1
	inv=0
	hp=1
	score=77777
	best=0
	hit()
	verify(death and not hp and mode=="play","last life animation")
	for i in demise.FINAL_FRAMES: demise.advance(self)
	verify(lives==0 and mode=="over","game over")
	var check=ConfigFile.new()
	verify(check.load("user://collaudo_ir.cfg")==OK and check.get_value("game","record")==77777,"save and reload")
	DirAccess.remove_absolute(ProjectSettings.globalize_path("user://collaudo_ir.cfg"))
	handle_menu()
	verify(lives==3 and score==0 and stage==0,"restart")
	combat_checks()
	advanced_checks()
	transition_checks()
	duel_checks()
	timing_checks()
	controls_checks()
	room_checks()
	input_edge_checks()
	weapon_checks()
	deck_checks()
	selection_checks()
	interaction_checks()
	diagnostics.checks(self)
	diagnostics.develop_checks(self)
	diagnostics.death_checks(self)
	print("FAILED=",failures)
	finish(failures)

func sandbox_case():
	stick=Vector2.ZERO
	start_level()
	banner=0
	hero=Vector2(190,228)
	inv=0
	for k in keys:
		keys[k]=false
		pressed[k]=false
	platforms.clear()
	decks.clear()
	items.clear()
	mobs.clear()
	shots.clear()

func step_hero(n=1):
	for i in n:
		move_player()
		for k in pressed: pressed[k]=false

func combat_checks():
	sandbox_case()
	pressed.jump=true
	keys.jump=true
	step_hero(19)
	pressed.jump=true
	step_hero()
	verify(jet and hops==0 and vel.y< -6,"double jump")
	pressed.jump=true
	step_hero()
	verify(vel.y> -7,"no third jump")
	pressed.dodge=true
	step_hero()
	verify(dash and vel.y==0 and not grounded,"aerial dash")
	hit()
	verify(hp==7,"dash invulnerability")
	step_hero(12)
	pressed.dodge=true
	step_hero()
	hit()
	verify(dash==0 and dash_cd and hp==6,"dash cooldown and vulnerability")
	sandbox_case()
	pressed.dodge=true
	step_hero(11)
	verify(hero.x>263 and grounded,"ground dash")
	sandbox_case()
	hero.y=144
	ledge(140,144,120)
	keys.down=true
	pressed.jump=true
	step_hero(26)
	verify(hero.y==228 and grounded,"drop through")
	sandbox_case()
	hero.y=153
	step_hero(4)
	pressed.jump=true
	keys.jump=true
	step_hero()
	verify(vel.y<0 and hops==1,"coyote jump preserves jet")
	sandbox_case()
	hero.y=222
	grounded=false
	vel.y=4
	hops=0
	keys.jump=true
	pressed.jump=true
	step_hero(3)
	verify(vel.y<0 and hops==1,"buffered landing jump")
	sandbox_case()
	pressed.guard=true
	keys.guard=true
	step_hero(12)
	verify(guard==0 and guard_cd==25,"miss cooldown")
	pressed.guard=true
	step_hero()
	verify(not guard,"early retry denied")
	step_hero(38)
	verify(not guard and not guard_cd,"holding cannot guard")
	sandbox_case()
	spawn(273,228,2)
	var shooter=mobs[0]
	bullet(center()+Vector2(24,0),Vector2.LEFT,4,0,0,shooter)
	pressed.guard=true
	step_hero()
	update_shots()
	verify(counter and shooter.stun and shots[0].damage==10 and shots[0].v.x>0,"projectile reflection")
	for i in 12: update_shots()
	verify(mobs.is_empty(),"return hits shooter")
	sandbox_case()
	pressed.guard=true
	step_hero()
	bullet(center(),Vector2.LEFT,2,0,9)
	update_shots()
	verify(hp==6 and not counter,"pink wave cannot be parried")
	sandbox_case()
	spawn(226,228,0)
	var claw=mobs[0]
	begin_attack(claw,0)
	verify(claw.wind and not claw.active,"melee telegraph")
	for i in claw.wind: update_mobs()
	pressed.guard=true
	step_hero()
	update_mobs()
	verify(counter and not guard and not guard_cd and claw.follow and hp==7,"double strike first parry")
	for i in 15:
		step_hero()
		update_mobs()
	pressed.guard=true
	step_hero()
	update_mobs()
	verify(claw.stun and counter,"double strike second parry")
	pressed.blade=true
	step_hero(6)
	verify(style==20 and not counter and mobs.is_empty(),"riposte")
	sandbox_case()
	spawn(250,228,3)
	var tank=mobs[0]
	bullet(tank.p-Vector2(5,20),Vector2.RIGHT,5,1)
	update_shots()
	verify(tank.hp>10.7,"frontal armor")
	bullet(tank.p-Vector2(-5,20),Vector2.LEFT,5,1)
	update_shots()
	verify(tank.hp<9.5,"rear weak point")
	sandbox_case()
	for i in 7:
		for slot in 4:
			spawn(220,228,i)
			var m=mobs.back()
			begin_attack(m,slot)
			var wind=m.wind
			var prep=enemy_frame(m)
			for j in wind: update_mobs()
			var active=m.active and m.wind==0 and m.attack==PATTERNS[i][slot]
			var strike=enemy_frame(m)
			inv=99
			for j in m.duration: update_mobs()
			verify(active and m.recover and prep!=strike and strike!=enemy_frame(m),"pattern "+FOES[i]+" "+str(slot))
			mobs.clear()
			shots.clear()
	sandbox_case()
	relays=[center()+Vector2(30,0)]
	pressed.blade=true
	step_hero(5)
	verify(relays.is_empty(),"relay melee")
	sandbox_case()
	menu("home")
	idx=3
	pressed.ok=true
	handle_menu()
	keys.right=true
	step_hero(68)
	keys.right=false
	keys.jump=true
	pressed.jump=true
	step_hero(19)
	pressed.jump=true
	step_hero(35)
	verify(training==2,"training double jump")
	keys.down=true
	pressed.jump=true
	step_hero(30)
	pressed.dodge=true
	step_hero(14)
	keys.down=false
	pressed.blade=true
	step_hero(18)
	verify(training==5 and mobs.size()==1,"training progression")
	for i in 260:
		if not mobs: break
		if mobs[0].wind==2: pressed.guard=true
		step_hero()
		update_mobs()
		if training==6: break
	pressed.blade=true
	step_hero(6)
	verify(training==8,"training riposte")
	step_hero(98)
	verify(training==0 and sector==0 and mobs.size()>0,"training to campaign")
	sector=2
	menu("over")
	pressed.ok=true
	handle_menu()
	verify(camera_x==2*SPAN and lives==3 and mode=="play","sector retry")
	sandbox_case()
	freeze=3
	pressed.blade=true
	holding_impact()
	pressed.blade=false
	holding_impact()
	holding_impact()
	verify(not holding_impact() and pressed.blade,"hitstop remembers blade")
	step_hero()
	verify(swing>0 and pending.is_empty(),"buffer consumed once")
	sandbox_case()
	spawn(224,228,5)
	var heavy=mobs[0]
	begin_attack(heavy,3)
	release(heavy)
	guard=6
	active_attack(heavy)
	verify(hp==5 and counter==0 and shots.size()==2,"slam bypasses guard and creates shockwaves")
	sandbox_case()
	spawn(225,228,1)
	var bull=mobs[0]
	begin_attack(bull,1)
	release(bull)
	guard=5
	active_attack(bull)
	verify(bull.stun>0 and bull.active==0 and counter,"charging beast parried")
	sandbox_case()
	spawn(220,194,4)
	var bird=mobs[0]
	begin_attack(bird,0)
	release(bird)
	guard=5
	active_attack(bird)
	verify(bird.stun>0 and not bird.active,"dive parried")
	sandbox_case()
	pressed.guard=true
	step_hero()
	step_hero(10)
	verify(guard==1,"eleventh parry frame active")
	step_hero()
	verify(guard==0,"twelfth parry frame closed")
	sandbox_case()
	menu("pause")
	idx=3
	pressed.ok=true
	handle_menu()
	pressed.ok=false
	pressed.right=true
	handle_menu()
	verify(mode=="guide" and idx==1,"bestiary navigation")
	pressed.back=true
	handle_menu()
	verify(mode=="pause","bestiary back to pause")
func attack_test(n):
	sandbox_case()
	if n in [13,14,15,16,17,18,19,22,23,27]:
		hero.y=115
		grounded=false
		hops=1
	air_chain=1 if n in [14,23] else 0
	if n in [20,21]: counter=25
	if n==24: dodge_window=25
	if n==28: carry=17
	if n==25: combo=1
	if n==26: fire_link=20
	if n==27: air_chain=1
	if n in [1,2,3]: combo=n
	if n==12: combo=1
	if combo: chain=19
	if n==4:
		keys.run=true
		keys.right=true
		vel.x=3
	if n==5:
		dash=7
		dash_cd=33
		dash_dir=1
	if n in [6,9,17,19,27]: keys.up=true
	if n in [7,10,15,16,18,23,25]: keys.down=true
	if n in [17,18]: keys.right=true
	if n in [8,9,10,11,12,16,21,22,23,25,27,28]:
		keys.heavy=true
		step_hero(31 if n==11 else 1)
		keys.heavy=false
	else: pressed.blade=true
	step_hero()
	verify(style==n and swing==move_length(n),"input "+Moves.DATA[n][0])
	var correct=true
	var contacts=0
	var d=Moves.DATA[n]
	for frame in move_length(n):
		if not swing: break
		if cutting() and body_frame()!=1000+(n*4+variant)*9+blade_frame()+(144 if n==28 else 0): correct=false
		if cutting():
			contacts+=1
			var edge=blade_line(blade_frame())
			var tip=edge[1]
			if not blade_intersects(Rect2(tip-Vector2.ONE,Vector2(2,2))): correct=false
			if blade_intersects(Rect2(hero+Vector2(95,0),Vector2(9,9))): correct=false
			if age<d[1] or age>=d[1]+d[2]: correct=false
		elif can_cancel(): correct=false
		step_hero()
	verify(correct and contacts>0 and contacts<=d[2],"frames, collision and whiff "+d[0])
	# Sample the actual blade midpoint against a live enemy, facing both ways.
	for facing in [-1,1]:
		sandbox_case()
		face=facing
		slash(n)
		age=d[1]+int(d[2]/2)
		var edge=blade_line(blade_frame())
		var spot=edge[0].lerp(edge[1],.75)
		spawn(spot.x,spot.y+18,0)
		var subject=mobs[0]
		blade_contact()
		var after=subject.hp
		blade_contact()
		verify(after<LIFE[0] and after==subject.hp,"single contact "+str(n)+" side "+str(facing))

func combo_trial():
	sandbox_case()
	spawn(226,228,6)
	var dummy=mobs[0]
	dummy.hp=100
	for i in 4:
		pressed.blade=true
		step_hero()
		verify(style==i and swing,"ground chain "+str(i))
		step_hero(7)
	verify(lockout and not can_cancel() and dummy.hp<100,"finisher lockout")
	sandbox_case()
	spawn(222,228,1)
	pressed.blade=true
	step_hero(7)
	keys.heavy=true
	step_hero()
	keys.heavy=false
	step_hero()
	verify(style==12,"light to guard break")
	sandbox_case()
	spawn(222,228,3)
	pressed.fire=true
	step_hero()
	update_shots()
	pressed.blade=true
	step_hero(9)
	verify(style==26 and stats.get("gunblade",0)>0,"shotgun into pull")
	sandbox_case()
	spawn(222,228,3)
	pressed.blade=true
	step_hero(9)
	pressed.fire=true
	step_hero()
	verify(stats.get("bladegun",0)>0 and shots.size()==9 and clip==5,"blade into tactical shot")
	sandbox_case()
	spawn(219,228,1)
	var enemy=mobs[0]
	keys.up=true
	pressed.heavy=true
	step_hero(11)
	verify(enemy.juggle==1 and enemy.vy<0 and connected,"launcher")
	keys.up=false
	keys.jump=true
	pressed.jump=true
	for i in 4:
		step_hero()
		update_mobs()
	verify(not grounded and not swing,"cancel launch into jump")
	pressed.blade=true
	for i in 7:
		step_hero()
		update_mobs()
	verify(style==13 and connected,"launch aerial pursuit")
	pressed.blade=true
	step_hero(7)
	verify(style==14,"air return")
	keys.down=true
	pressed.heavy=true
	step_hero()
	verify(style==23,"air finisher input")
	step_hero(16)
	verify(grounded and impact_ring,"air finisher landing")
	sandbox_case()
	hero.y=140
	grounded=false
	spawn(220,140,6)
	pressed.blade=true
	step_hero(7)
	pressed.jump=true
	keys.jump=true
	step_hero()
	verify(hops==0 and jet and not swing,"air blade into double jump")
	pressed.dodge=true
	step_hero()
	verify(dash and not grounded,"jet into air dash")
	pressed.blade=true
	step_hero(2)
	verify(style==5 and not dash and dash_cd>0,"air dash into phantom")
	sandbox_case()
	hero.y=90
	grounded=false
	air_budget=0
	pressed.blade=true
	step_hero()
	verify(not swing,"air chain cap")
	sandbox_case()
	pressed.blade=true
	step_hero(6)
	pressed.dodge=true
	step_hero()
	verify(dash and not swing,"light whiff defensive cancel")
	sandbox_case()
	for i in 7:
		slash(0)
		connected=true
		age=6
	verify(lockout and streak==7,"mandatory recovery after seven")
	sandbox_case()
	counter=30
	spawn(215,228,6)
	pressed.blade=true
	step_hero(7)
	pressed.blade=true
	step_hero()
	verify(style==0 and swing and not counter,"riposte follow-up")

func advanced_checks():
	for i in 8:
		sandbox_case()
		var dir=Vector2.RIGHT.rotated(i*PI/4).round()
		keys.up=dir.y<0
		keys.down=dir.y>0
		keys.left=dir.x<0
		keys.right=dir.x>0
		keys.fire=true
		pressed.fire=true
		grounded=false
		hero.y=147
		step_hero()
		verify(aim==dir and not low and shots[4].v.normalized().is_equal_approx(dir.normalized()),"aim "+str(dir))
		stick=-dir
		step_hero()
		verify(aim==-dir and axis()==dir,"right stick "+str(i))
	sandbox_case()
	clip=0
	step_hero(36)
	verify(clip==0 and loading==0,"no free reload")
	reserve=2
	clip=4
	pressed.reload=true
	step_hero()
	verify(loading and body_frame()==321,"manual reload")
	for i in 29: attack_test(i)
	combo_trial()
	for level in 4:
		difficulty=level
		sandbox_case()
		pressed.guard=true
		keys.guard=true
		step_hero(PARRY[level])
		verify(guard==1,"parry length "+LEVELS[level])
		step_hero(45)
		verify(guard==0 and not guard_cd,"no held shield "+LEVELS[level])
		pressed.dodge=true
		step_hero(ROLL[level])
		hit()
		var avoided=hp==7
		step_hero()
		hit()
		verify(avoided and hp==6 and dash_cd>0,"dodge end "+LEVELS[level])
		sandbox_case()
		for i in 3:
			spawn(285+i*10,228,1)
			mobs.back().cd=0
		update_mobs()
		var windups=0
		for m in mobs:
			if m.wind: windups+=1
		verify(windups==1 and schedule>0,"attack spacing "+LEVELS[level])
		print("BALANCE ",LEVELS[level]," wind=",mobs[0].wind," spacing=",schedule," parry=",PARRY[level]," dash=",ROLL[level]," cd=",COOLDOWN[level])
	difficulty=1


func transition_checks():
	# Feed the next input at the first recovery frame after a confirmed contact.
	# Compare the input dispatcher with the ground / air route table.
	var attempts=0
	var mismatch=0
	for n in 29:
		for airborne in [false,true]:
			for action in ["neutral","up","down","rise","dive","heavy","lift","crush","shot","roll","parry","jump"]:
				sandbox_case()
				if airborne:
					hero.y=132
					grounded=false
				slash(n)
				connected=true
				age=Moves.DATA[n][1]+Moves.DATA[n][2]-1
				swing=move_length(n)-age
				var left=swing-1
				var blocked=n in [3,11,16,21,23,25,27,28]
				var expected=-1
				match action:
					"shot": pressed.fire=true
					"roll": pressed.dodge=true
					"parry": pressed.guard=true
					"jump":
						pressed.jump=true
						keys.jump=true
					_:
						if action in ["up","rise","lift"]: keys.up=true
						if action in ["down","dive","crush"]: keys.down=true
						if action in ["dive","rise"]: keys.right=true
						if action in ["heavy","lift","crush"]: pressed.heavy=true
						else: pressed.blade=true
						var ground_map={"neutral":combo,"up":6,"down":7,"rise":17,"dive":18,"heavy":12 if combo else 8,"lift":9,"crush":25 if combo else 10}
						var air_map={"neutral":14,"up":19,"down":15,"rise":17,"dive":18,"heavy":22,"lift":27,"crush":23}
						expected=air_map[action] if airborne else ground_map[action]
				step_hero()
				var valid=false
				if blocked: valid=style==n and swing==left and not dash and not guard and shots.is_empty()
				elif expected>=0: valid=style==expected and age==0
				elif action=="shot": valid=not swing and shots.size()==9
				elif action=="roll": valid=dash and not swing
				elif action=="jump": valid=vel.y<0 and not swing
				else: valid=guard and not swing
				if not valid:
					print("BAD LINK ",n," ",airborne," ",action," -> ",style," expected=",expected)
					mismatch+=1
				attempts+=1
	verify(mismatch==0,"transition matrix "+str(attempts)+" cases")
	sandbox_case()
	var longest=0
	var length=0
	var last_total=0
	for i in 480:
		pressed.blade=i%3==0
		step_hero()
		if swing and age==0:
			last_total+=1
			length+=1
			longest=maxi(longest,length)
		if not swing: length=0
		if cutting(): connected=true
	verify(longest<=7 and last_total>8,"continuous light inputs forced recovery")
	sandbox_case()
	spawn(224,228,0)
	var unit=mobs[0]
	unit.hp=200
	for i in 6:
		slash(9)
		connect_blade(unit)
	verify(unit.juggle==3,"three-launch limit")
	sandbox_case()
	for i in 4:
		difficulty=i
		keys.dodge=true
		pressed.dodge=true
		step_hero(68)
		verify(dash==0 and dash_cd==0,"held dodge cannot repeat "+LEVELS[i])
	difficulty=1

func gallery():
	sandbox_case()
	sheet_check=0
	queue_redraw()
	await snapshot("guardie")
	sheet_check=-1
	queue_redraw()
	for page in ["route","weapon","difficulty","help","moves","guide","home","labmenu"]:
		menu(page)
		idx={"route":4,"weapon":1,"difficulty":1,"moves":28,"guide":9}.get(page,0)
		clock=20
		queue_redraw()
		await snapshot(page)
		if page=="weapon":
			idx=0
			queue_redraw()
			await snapshot("pump")
		if page=="route":
			for i in 4:
				idx=i
				queue_redraw()
				await snapshot("route"+str(i))
	controls.gamepad=true
	controls.sony=true
	control_page=1
	menu("help")
	idx=9
	queue_redraw()
	await snapshot("playstation")
	control_page=2
	idx=3
	queue_redraw()
	await snapshot("vibration")
	controls.gamepad=false
	for n in [3,9,11,16,17,20,24,25,26,27,28]:
		sandbox_case()
		stage=n%3
		hero=Vector2(184,144 if n in [16,17] else 228)
		grounded=hero.y==228
		spawn(254,228,3)
		spawn(325,142,4)
		ledge(245,165,120)
		slash(n)
		age=Moves.DATA[n][1]+int(Moves.DATA[n][2]/2)
		queue_redraw()
		await snapshot("forma"+str(n))
	lab_index=14
	room_setup()
	lab_data=false
	for i in 130:
		tick+=1
		step_hero()
		update_mobs()
		update_shots()
		queue_redraw()
		await RenderingServer.frame_post_draw
		if warning==warning_total and warning: await snapshot("lock")
		if flight and shots and shots[0].time==2: await snapshot("salvo")
		if result_time==16: await snapshot("esito")
	lab_index=0
	room_setup()
	lab_data=true
	hero=Vector2(170,228)
	for i in 35:
		tick+=1
		synthetic(controls,false,-1,i in [0,8,16,24])
		read_input()
		step_hero()
		update_mobs()
		queue_redraw()
		await RenderingServer.frame_post_draw
		if i==5: await snapshot("boxes")
	lab_data=false
	room_setup()
	hero=Vector2(270,228)
	keys.right=true
	stick=Vector2.LEFT
	pressed.fire=true
	step_hero()
	queue_redraw()
	await snapshot("reverse")
	verify(shots.size()==9 and face==1 and shots[4].v.x<0,"rendered reverse shot")
	for i in 45:
		tick+=1
		if i==6: stick=Vector2.ZERO
		if i==23: pressed.reload=true
		step_hero()
		queue_redraw()
		await RenderingServer.frame_post_draw
	for attempt in 4:
		room_setup()
		hero=Vector2(180,228)
		for i in 30:
			tick+=1
			pressed.guard=i==0
			step_hero()
			if i==[1,8,12,21][attempt]: bullet(center(),Vector2.LEFT,2)
			update_shots()
			queue_redraw()
			await RenderingServer.frame_post_draw
			if i==3 and attempt==0: await snapshot("precision")
	for offset in [0,1,2]:
		room_setup()
		hero=Vector2(214,157)
		grounded=false
		keys.up=offset==0
		keys.down=offset==1
		keys.right=true
		pressed.dodge=true
		for i in 16:
			tick+=1
			step_hero()
			queue_redraw()
			await RenderingServer.frame_post_draw
			if i==3 and offset==0: await snapshot("airdash")
	weapon=1
	lab_index=0
	room_setup()
	stick=Vector2.RIGHT
	pressed.fire=true
	for i in 8:
		tick+=1
		step_hero()
		update_mobs()
		update_shots()
		queue_redraw()
		await RenderingServer.frame_post_draw
		if i==3: await snapshot("shock")
	loading=9
	queue_redraw()
	await snapshot("reload")
	weapon=0
	print("GALLERY POSES ",animation_log.keys())
	finish(failures)

# Acquisition follows the moving target. The shared cue freezes origin and
# direction. After release each round collides independently.
var volley=[]
var warning=0
var warning_total=0
var last_result=""
var result_time=0
var beat=0

func is_gallery_sector(i):
	return stage!=TOWER and i==[1,2,4][stage]

func laser_reserved():
	if curtain or warning or flight or result_time>10: return true
	for m in mobs:
		if m.type>=7 and m.wind>0 and m.wind<=12 and laser_gap<13: return true
	return false

func track(m):
	m.dir=1 if hero.x>=m.p.x else -1
	m.origin=m.p+Vector2(m.dir*7,-26)
	m.target=center()
	m.ray=(m.target-m.origin).normalized()
	if m.ray==Vector2.ZERO: m.ray=Vector2(m.dir,0)

func scout_step(m,_busy):
	m.beam=maxi(0,m.beam-1)
	if m.locked: return
	if m.active:
		m.active-=1
		return
	if m.recover:
		m.recover-=1
		return
	track(m)
	if m.wind:
		m.wind=maxi(1,m.wind-1)
		return
	if m.cd>0:
		m.cd-=1
		m.walk=true
		m.p.x=clampf(m.p.x-m.dir*1.28,m.base.x-34,m.base.x+34)
		return
	m.wind=[57,47,40,34][tier]+(6 if m.type==9 else 0)
	if m.type==8 and m.cycle%3: m.wind=21
	m.total=m.wind

func dispatch_lasers():
	if result_time: result_time-=1
	if flight:
		if not shots.any(func(s): return s.kind==Balance.SNIPER): flight=1
		flight-=1
		if flight: return
		last_result="COLPITO" if salvo_hit else ("SCHIVATA" if salvo_dodge else "MANCATO")
		count_event("beam_hit" if salvo_hit else "beam_evaded")
		result_time=16
	if warning:
		for m in volley: m.wind=warning
		warning-=1
		if warning: return
		flight=1
		salvo_hit=false
		salvo_dodge=false
		for m in volley:
			m.locked=false
			m.wind=0
			m.active=6
			m.duration=6
			m.beam=1
			m.cycle+=1
			m.lasers+=1
			m.recover=[42,20 if m.cycle%3 else 62,52][m.type-7]
			m.cd=12 if m.type!=8 else 4
			var speed=maxf(Balance.MIN_SPEED,m.target.distance_to(m.origin)/Balance.FLIGHT)
			bullet(m.origin,m.ray,speed,0,Balance.SNIPER,m)
			flight=maxi(flight,ceili(510.0/speed)+1)
			spark(m.origin+m.ray*15,RED,6)
			count_event("laser"+str(m.type))
		laser_shortest=mini(laser_shortest,tick-laser_last)
		laser_last=tick
		count_event("volley")
		if volley.size()>1: count_event("synchronized")
		sound("bolt",1.3)
		volley.clear()
		laser_gap=COOLDOWN[tier]+[19,13,9,6][tier]-mini(4,wave)
		return
	if laser_gap or curtain or death or hurt: return
	var candidates=[]
	for m in mobs:
		if m.type<7 and (m.wind or m.active): return
		if m.type>=7 and m.wind and m.wind<=6+(6 if m.type==9 else 0) and not m.stun and not m.shock and not m.wait:
			candidates.append(m)
	if not candidates: return
	for s in shots:
		if s.damage==0: return
	# Allow the slowest current commitment to resolve before the hit.
	var lead=Balance.LOCK[tier]
	if dash_cd>lead-5 or lockout>lead-5: return
	if candidates.size()>1 and (beat%2==0 or wave>=3 and beat%3==0):
		volley=candidates
	else:
		candidates.sort_custom(func(a,b): return a.lasers<b.lasers)
		volley=[candidates.front()]
	beat+=1
	warning=lead
	warning_total=lead
	for m in volley:
		m.locked=true
		m.wind=lead
		track(m)
		count_event("locks")
	sound("latch",1.24)

func laser_overlay(cam):
	if warning:
		var age_lock=warning_total-warning
		var pulse=maxf(0,1.0-age_lock/10.0)
		var ret=volley[0].target-cam
		for m in volley:
			var start=m.origin-cam
			draw_dashed_line(start,start+m.ray*530,Color("ff5548"),1,6)
			draw_line(start,ret,Color(1,.17,.28,.7),2)
			glow(start,23,RED)
		for edge in [0,1]:
			for i in 6:
				var tint=Color(1,.08,.23,(6-i)*(.018+pulse*.044))
				draw_rect(Rect2(i if not edge else 479-i,0,1,270),tint)
				draw_rect(Rect2(0,i if not edge else 269-i,480,1),tint)
		var radius=7+sin(PI*pulse)*13
		glow(ret,24+18*pulse,RED)
		draw_arc(ret,radius,0,TAU,32,INK,4)
		draw_arc(ret,radius,-PI/2,-PI/2+TAU*warning/warning_total,32,GOLD,2)
		for a in 4:
			var ray=Vector2.RIGHT.rotated(a*PI/2)
			draw_line(ret+ray*6,ret+ray*16,Color.WHITE,2)
		panel(166,36,148,17)
		label("SCATTA   x%d   %02d"%[volley.size(),warning],240,39,GOLD,1,true)
	elif result_time:
		panel(166,36,148,17)
		label(last_result,240,39,RED if salvo_hit else ICE,1,true)

func draw_scout(m,cam):
	var pos=m.p-cam
	var idx_s=m.type-7
	var tint=[RED,GOLD,VIOLET][idx_s]
	var anim=0
	var frame=int(m.time/6)%6
	if (m.hit or m.stun or m.shock) and not m.locked:
		anim=6
		frame=mini(5,maxi(0,5-m.hit))
	elif m.active or m.beam:
		anim=4
		frame=mini(5,(m.duration-m.active)%10)
	elif m.locked:
		anim=3
		frame=5-mini(5,int(m.wind/3))
	elif m.wind:
		anim=2
		frame=mini(5,int((m.total-m.wind)/7))
	elif m.recover:
		anim=5
		frame=5-mini(5,int(m.recover/8))
	elif m.walk:
		anim=1
		frame=int(m.time/3)%6
	sprite(pos,m.dir,2008+idx_s*48+anim*6+frame,Color(2,2,2) if m.hit>2 else Color.WHITE)
	var icon=pos-Vector2(0,56)
	draw_circle(icon,9,INK)
	if idx_s==2: draw_arc(icon,6,0,TAU,16,VIOLET,2)
	else:
		for i in (3 if idx_s==1 else 1):
			var x=icon.x+(i-idx_s)*4
			draw_line(Vector2(x,icon.y+4),Vector2(x+2,icon.y-4),tint,2)
	if m.hp<m.max: draw_line(pos+Vector2(-14,2),pos+Vector2(28.0*m.hp/m.max-14,2),tint,2)
	if m.wind and not m.locked:
		draw_line(m.origin-cam,m.target-cam,Color("ff263d"),1)
		var left=maxi(0,m.wind-(12 if m.type==9 else 6))
		var r=10+31.0*left/maxi(1,m.total)
		draw_arc(m.target-cam,r,0,TAU,32,RED,1)
	if m.locked:
		mark(icon+Vector2(18,0),true)

func begin_curtain():
	curtain=125
	curtain_used=true
	curtain_spent=false
	curtain_side=1 if hero.x>camera_x+240 else -1
	shots.clear()
	sound("alarm")
	count_event("wall")

func wall_x():
	return (0 if curtain_side>0 else 480)+curtain_side*(66-curtain)*8

func update_curtain():
	if not curtain: return
	curtain-=1
	if curtain<=66 and curtain>0:
		if curtain>20 and hero.y>193:
			hit(true,Vector2.ZERO,Balance.WALL[tier])
		if not curtain_spent and abs(hero.x-camera_x-wall_x())<=12:
			curtain_spent=true
			hit(true,Vector2.ZERO,Balance.WALL[tier])
	if not curtain: delay=36

func draw_curtain():
	if not curtain: return
	var x=clampf(wall_x(),4,476)
	if curtain>66:
		draw_dashed_line(Vector2(0,193),Vector2(480,193),VIOLET,2,6)
		for y in range(90,217,38): label(">>" if curtain_side==1 else "<<",12 if curtain_side==1 else 450,y,VIOLET)
		draw_line(Vector2(0,225),Vector2(480*(125-curtain)/59.0,225),GOLD,3)
	else:
		for y in range(195,229 if curtain>20 else 195,6):
			draw_line(Vector2(0,y),Vector2(480,y),Color(VIOLET,.62),3)
		draw_line(Vector2(x,35),Vector2(x,228),Color(VIOLET,.36),15)
		draw_line(Vector2(x,35),Vector2(x,228),VIOLET,7)
		draw_line(Vector2(x,35),Vector2(x,228),Color.WHITE,2)
		mark(Vector2(x,97),true)


func interaction_checks():
	# Sample the envelope at ordinary speed and during a crossing at speed.
	for level in 4:
		difficulty=level
		for dir in [-1,1]:
			sandbox_case()
			hero_step=Vector2(33*dir,0)
			bullet(Vector2(hero.x-20*dir,211),Vector2(-dir,0),25,0,Balance.SNIPER)
			update_shots()
			verify(hp==7-Balance.injury(Balance.SNIPER,level),"relative motion sweep "+str(dir))
		sandbox_case()
		spawn(224,228,5)
		var m=mobs[0]
		m.attack=5
		m.active=4
		m.duration=4
		active_attack(m)
		verify(hp==7-Balance.MELEE[5][level],"demolisher damage "+LEVELS[level])
	sandbox_case()
	difficulty=1
	weapon=1
	hero.y=146
	ledge(108,146,160)
	decks.install(platforms,0,Decks.LIFT,Vector2(45,-25))
	spawn(320,146,1)
	var foe=mobs[0]
	pressed.fire=true
	for i in 9:
		tick+=1
		step_hero()
		update_shots()
	verify(grounded and foe.shock and hero.x<190 and platforms[0].position.x>108 and absf(hero.y-platforms[0].position.y)<.01,"shoot and paralyze from moving lift")
	keys.down=true
	pressed.dodge=true
	step_hero(11)
	verify(hero.y>218 and dash==1 and not grounded,"drop dash through moving deck")
	sandbox_case()
	weapon=0
	hero.y=99
	grounded=false
	keys.down=true
	pressed.dodge=true
	ledge(60,173,250)
	step_hero(11)
	verify(hero.y>173 and dash==1 and not grounded,"late crossing of deck during air dodge")
	step_hero(18)
	verify(hero.y==228 and grounded,"solid base catches missed deck")
	sandbox_case()
	ledge(101,176,145)
	decks.install(platforms,0,Decks.GRID)
	hero.y=176
	tick=91
	step_hero()
	verify(decks.support().warn and not decks.support().hot,"grid prewarning")
	tick=142
	step_hero()
	keys.jump=true
	pressed.jump=true
	step_hero()
	verify(vel.y< -7 and not grounded and hp==7,"jump at full speed on live grid")
	for level in 4:
		sandbox_case()
		difficulty=level
		spawn(414,100,7)
		mobs[0].wind=4
		mobs[0].total=40
		dispatch_lasers()
		var emitter=mobs[0]
		var point=emitter.target
		verify(warning==Balance.LOCK[level],"reaction time "+LEVELS[level])
		for i in Balance.LOCK[level]:
			tick+=1
			if i==10:
				pressed.dodge=true
				keys.up=true
			step_hero()
			update_mobs()
			update_shots()
		verify(emitter.target==point and point!=center() and shots.size()==1,"nonhoming live projectile "+LEVELS[level])
		for i in 12:
			step_hero()
			update_mobs()
			update_shots()
		verify(hp==7,"vertical escape after cue "+LEVELS[level])
	difficulty=1

func selection_checks():
	controls.select(0,"Xbox Controller")
	controls.clear()
	menu("home")
	nav_tap(JOY_BUTTON_A)
	nav_tap(JOY_BUTTON_DPAD_UP)
	nav_tap(JOY_BUTTON_A)
	nav_tap(JOY_BUTTON_A)
	verify(mode=="weapon" and route_choice==4,"preflight navigation")
	nav_tap(JOY_BUTTON_B)
	verify(mode=="difficulty" and idx==difficulty,"back from weapon")
	nav_tap(JOY_BUTTON_B)
	verify(mode=="route" and idx==4,"back from difficulty")
	nav_tap(JOY_BUTTON_B)
	verify(mode=="home","cancel without starting")
	for route in 5:
		for level in LEVELS.size():
			for gun in 2:
				menu("home")
				nav_tap(JOY_BUTTON_A)
				for i in posmod(route-idx,5): nav_tap(JOY_BUTTON_DPAD_DOWN)
				nav_tap(JOY_BUTTON_A)
				for i in posmod(level-idx,LEVELS.size()): nav_tap(JOY_BUTTON_DPAD_DOWN)
				nav_tap(JOY_BUTTON_A)
				if idx!=gun: nav_tap(JOY_BUTTON_DPAD_DOWN)
				clip=0
				reserve=5
				nav_tap(JOY_BUTTON_A)
				verify(mode=="play" and mission==route-1 and stage==maxi(route-1,0) and difficulty==level and weapon==gun and clip==6 and not reserve,"select %d %d %d"%[route,level,gun])
				aim=Vector2.RIGHT
				shoot()
				verify(shots.size()==(1 if gun else 9),"loadout shot")
	difficulty=NIGHTMARE
	new_game(TOWER)
	for i in Spire.ROUTES.size():
		sector=i
		menu("over")
		nav_tap(JOY_BUTTON_A)
		verify(hero.y==FLOOR_Y-i*Spire.RISE and hero.y-camera_y==228 and weapon==1 and sector==i,"restart floor "+str(i))
	menu("home")
	idx=4
	nav_tap(JOY_BUTTON_A)
	idx=9
	nav_tap(JOY_BUTTON_DPAD_RIGHT)
	verify(weapon==0 and lab and mode=="labmenu","swap gun in training")
	menu("home")
	route_choice=0
	difficulty=1
	new_game()
	for level in 4:
		for kind in Balance.RADII:
			difficulty=level
			sandbox_case()
			bullet(Vector2(5,210),Vector2.RIGHT,430,0,kind)
			update_shots()
			verify(hp==7-Balance.injury(kind,level),"fast collision %d %d"%[kind,level])
			sandbox_case()
			var y=193-Balance.radius(kind,level)-1
			bullet(Vector2(5,y),Vector2.RIGHT,430,0,kind)
			update_shots()
			verify(hp==7,"outside radius %d %d"%[kind,level])
	difficulty=1

func deck_checks():
	for level in 4:
		for direction in [-1,1]:
			sandbox_case()
			difficulty=level
			hero.y=201 if direction<0 else 109
			ledge(110,109,160)
			ledge(110,148,160)
			ledge(110,177,160)
			ledge(110,201,160)
			keys.up=direction<0
			keys.down=direction>0
			pressed.dodge=true
			var start=hero.y
			var valid=true
			var protection=0
			for i in 11:
				step_hero()
				if dash>11-ROLL[level]: protection+=1
				valid=valid and dash==11-i and signf(vel.y)==direction and dash_cd==COOLDOWN[level]-i
			verify(valid and protection==ROLL[level] and absf(hero.y-start)>76,"vertical duration speed cooldown immunity %d %d"%[level,direction])
			step_hero(33)
			verify(grounded and hero.y==(148 if direction<0 else 201),"land after vertical dash")
	sandbox_case()
	difficulty=1
	hero.y=201
	keys.down=true
	pressed.dodge=true
	step_hero(11)
	verify(hero.y==228 and dash==1 and dash_cd==36,"dash cannot cross solid floor")
	for travel in [Vector2(60,0),Vector2(0,-50),Vector2(41,-37)]:
		sandbox_case()
		ledge(115,170,148)
		decks.install(platforms,0,Decks.LIFT,travel)
		hero.y=170
		var valid=true
		for i in 365:
			tick=i
			step_hero()
			valid=valid and grounded and absf(hero.x-platforms[0].position.x-75)<.02 and absf(hero.y-platforms[0].position.y)<.01
		verify(valid,"moving deck no drift "+str(travel))
		pressed.jump=true
		keys.jump=true
		step_hero()
		verify(not grounded and vel.y<0,"jump detaches from lift")
	sandbox_case()
	ledge(100,166,180)
	hero.y=166
	decks.install(platforms,0,Decks.PHASE)
	tick=100
	step_hero()
	verify(grounded and decks.support().warn,"phase prewarning")
	tick=112
	step_hero()
	verify(not grounded and hero.y>166,"loss of support")
	tick=180
	step_hero()
	verify(not grounded and hero.y>166,"no snap on rematerialization")
	sandbox_case()
	ledge(100,166,180)
	hero.y=166
	decks.install(platforms,0,Decks.GRID)
	tick=138
	keys.right=true
	step_hero(5)
	verify(hp==7 and grounded and absf(vel.x-2.45*Decks.SLOW)<.01,"grid slows without damage")
	pressed.dodge=true
	step_hero()
	verify(dash==11 and vel.x>9,"grid does not slow dodge")
	sandbox_case()

func weapon_checks():
	weapon=1
	sandbox_case()
	spawn(360,228,0)
	var unit=mobs[0]
	unit.hp=50
	pressed.fire=true
	step_hero()
	verify(clip==5 and shots.size()==1 and shots[0].v==Vector2(16,0) and cd==52,"single precise revolver round")
	for i in 12: update_shots()
	verify(unit.hp==46.75 and unit.shock==76 and fire_link,"paralysis at medium range")
	var old_pos=unit.p
	for i in 52:
		update_mobs()
		step_hero()
	verify(unit.p==old_pos and unit.shock==24,"immobilization")
	pressed.fire=true
	step_hero()
	for i in 12: update_shots()
	verify(unit.shock==24 and unit.hp==43.5,"no chained paralysis")
	for i in 24: update_mobs()
	verify(not unit.shock and unit.immunity==104,"resistance after recovery")
	var sample={"damage":Balance.ARC_DAMAGE,"p":unit.p,"v":Vector2.RIGHT}
	arc_hit(unit,sample)
	verify(not unit.shock,"resistance prevents immediate repeat")
	for i in 104: update_mobs()
	arc_hit(unit,sample)
	verify(unit.shock==76,"susceptible after immunity")
	sandbox_case()
	spawn(320,228,6)
	arc_hit(mobs[0],sample)
	verify(mobs[0].shock==24,"shorter mini boss paralysis")
	boss={"p":Vector2(390,122),"hp":100,"hit":0}
	arc_hit(null,sample)
	verify(boss.hp==96.75 and not boss.has("shock"),"boss takes only damage")
	weapon=0
	sandbox_case()

func duel_checks():
	sandbox_case()
	for i in 6:
		pressed.fire=true
		step_hero()
		verify(shots.size()==9 and clip==5-i and cd==29,"shell %d nine pellets"%(i+1))
		shots.clear()
		step_hero(33)
	keys.fire=true
	pressed.fire=true
	pressed.reload=true
	step_hero(120)
	verify(not shots and not clip and not reserve,"empty gun and no regeneration")
	give_shell(2,"TEST")
	pressed.reload=true
	step_hero(19)
	verify(reserve==1 and clip==1 and loading,"one shell transferred")
	pressed.blade=true
	step_hero(18)
	verify(not loading and reserve==1 and clip==1,"blade interrupts reload")
	sandbox_case()
	keys.fire=true
	pressed.fire=true
	step_hero(100)
	verify(clip==5 and shots.size()==9,"one trigger one shell")
	verify(shots[0].v.y<0 and shots[8].v.y>0 and shots[4].v.y==0,"pellet spread")
	for d in [26,54,79,110,147]:
		sandbox_case()
		spawn(hero.x+d,228,1)
		var unit=mobs[0]
		unit.hp=50
		begin_attack(unit,1)
		pressed.fire=true
		step_hero()
		for i in 12: update_shots()
		print("FALLOFF d=",d," damage=",50-unit.hp," stunned=",unit.stun)
		if d==26: verify(50-unit.hp>14 and unit.stun and not unit.wind,"close interrupt")
		if d==110: verify(unit.hp>48.5 and not unit.stun,"negligible long range")
		if d==147: verify(unit.hp==50,"hard range cap")
	sandbox_case()
	pressed.fire=true
	step_hero(2)
	verify(hero.x<187 and recoil,"kickback")
	sandbox_case()
	guard_cd=5
	pressed.guard=true
	step_hero(5)
	verify(guard==PARRY[1],"buffer before recovery")
	sandbox_case()
	guard_cd=9
	pressed.guard=true
	step_hero(10)
	verify(not guard,"discard expired parry")
	sandbox_case()
	pressed.dodge=true
	step_hero()
	hit()
	hit()
	verify(dodge_window and dash_awarded and hp==7 and dodge_glow,"perfect dodge")
	step_hero(11)
	pressed.blade=true
	step_hero()
	verify(style==24 and not dodge_window,"perfect dodge follow-up")
	sandbox_case()
	pressed.dodge=true
	step_hero(4)
	hit()
	verify(not dodge_window and hp==7,"ordinary dodge no reward")
	sandbox_case()
	for i in 5: style_gain(i,10)
	var before=flair
	for i in 5: style_gain(4,10)
	verify(flair<before,"repetition penalty")
	var after=flair
	hit()
	verify(flair<after,"damage penalty")
	sandbox_case()
	var anim_used={}
	for n in 29:
		var times=[]
		for attempt in 4:
			grounded=n not in [13,14,15,16,17,18,19,22,23,27]
			slash(n)
			hero=Vector2(170,163)
			age=Moves.DATA[n][1]+2
			var identity=body_frame()
			anim_used[int((identity-1000)/9)]=true
			var endpoints=blade_line(blade_frame())
			times.append([swing,endpoints[0],endpoints[1]])
		verify(times.count(times.front())==4,"invariant variants "+Moves.DATA[n][0])
	verify(anim_used.size()==116,"all 116 contextual sword animations selected")
	sandbox_case()
	var variants={}
	for turn in 4:
		pressed.blade=true
		step_hero()
		variants[variant]=true
		step_hero(32)
	verify(variants.size()==4,"four neutral openers via repeated input")
	sandbox_case()
	pressed.blade=true
	step_hero(1)
	verify(style==0,"branch starter")
	for kind in [7,8,9]:
		for action in ["still","guard","ground_dash","air_dash","jump","walk"]:
			sandbox_case()
			difficulty=1
			spawn(394,124,kind)
			var m=mobs[0]
			m.cd=0
			for i in 110:
				tick+=1
				update_mobs()
				if warning: break
			verify(warning==Balance.LOCK[1] and m.locked,"telegraph "+str(kind)+" "+action)
			var initial=m.target
			var initial_ray=m.ray
			var premature=false
			for i in Balance.LOCK[1]:
				tick+=1
				keys.left=action=="walk"
				if action in ["jump","air_dash"]:
					pressed.jump=i==(4 if action=="jump" else 14)
					keys.jump=true
				if action=="guard" and warning==2: pressed.guard=true
				if action in ["air_dash","ground_dash"] and warning==7:
					keys.up=true
					pressed.dodge=true
				step_hero()
				update_mobs()
				if warning and shots: premature=true
			verify(not premature and shots.size()==1 and shots[0].kind==Balance.SNIPER and hp==7,"delayed live round "+action)
			verify(initial==m.target and m.ray==initial_ray,"fixed trajectory "+str(kind)+" "+action)
			for i in 10:
				update_shots()
				step_hero()
				update_mobs()
			if action!="walk": verify(hp==(5 if action in ["still","guard"] else 7) and not counter,"swept contact "+action)
			verify(m.recover>0,"sniper recovery "+str(kind)+" "+action)
	for level in 4:
		sandbox_case()
		difficulty=level
		for i in 3:
			spawn([66,413,226][i],[124,156,98][i],7+i)
			mobs.back().cd=0
		var max_live=0
		var max_tracking=0
		var fired={}
		for i in 580:
			tick+=1
			if warning==1:
				keys.right=hero.x<240
				keys.left=not keys.right
				keys.up=true
				pressed.dodge=true
			step_hero()
			update_mobs()
			update_shots()
			var live=0
			var tracking=0
			for m in mobs:
				if m.locked or m.active: live+=1
				if m.wind: tracking+=1
				if m.lasers: fired[m.type]=true
			max_live=maxi(live,max_live)
			max_tracking=maxi(tracking,max_tracking)
		print("LANES ",LEVELS[level]," tracking=",max_tracking," simultaneous=",max_live," shortest=",laser_shortest)
		verify(hp==7 and max_live==3 and max_tracking==3 and fired.size()==3 and laser_shortest>=COOLDOWN[level],"coordinated snipers "+LEVELS[level])
		for start in [65,210,390]:
			sandbox_case()
			hero.x=(sector+1)*SPAN-480+start
			camera_x=hero.x-start
			zone=1
			begin_curtain()
			for i in 125:
				keys.jump=curtain in range(4,45) or curtain in range(47,77)
				pressed.jump=curtain in [76,44]
				if curtain<=66 and abs(wall_x()+camera_x-hero.x)<30 and not dash_cd:
					pressed.dodge=true
					keys.left=curtain_side>0
					keys.right=curtain_side<0
				step_hero()
				update_curtain()
			verify(hp==7,"aerial wall escape "+str(start)+" "+LEVELS[level])
	difficulty=1


func timing_checks():
	for level in 4:
		difficulty=level
		var results=[]
		for offset in range(0,20):
			sandbox_case()
			pressed.guard=true
			keys.guard=true
			step_hero(offset+1)
			bullet(center(),Vector2.LEFT,2)
			update_shots()
			if counter: results.append(offset)
		verify(results==range(PARRY[level]),"effective guard window "+LEVELS[level]+" "+str(results))
		var perfect_frames=[]
		for offset in 12:
			sandbox_case()
			pressed.dodge=true
			step_hero(offset+1)
			hit()
			if dodge_window: perfect_frames.append(offset)
		verify(perfect_frames==[0,1,2],"dodge timing "+LEVELS[level])
	difficulty=1
	sandbox_case()
	var points=[]
	for i in 4:
		slash(0)
		age=Moves.DATA[0][1]
		points.append(blade_line(blade_frame()))
	verify(points.count(points[0])==4,"equal entry hitboxes")
	sandbox_case()
	flair=120
	pressed.blade=true
	step_hero()
	spawn(220,228,6)
	step_hero(6)
	verify(flair>120,"offensive style bonus")
	sandbox_case()
	air_chain=1
	grounded=false
	hero.y=146
	air_budget=2
	spawn(222,146,6)
	pressed.blade=true
	step_hero(7)
	verify(air_rebate and air_budget==2,"aerial variety unlocks another link")
	sandbox_case()
	spawn(300,144,9)
	var sniper=mobs[0]
	sniper.cd=0
	for i in 80: scout_step(sniper,1)
	dash_cd=45
	dispatch_lasers()
	verify(not sniper.locked and sniper.wind,"hold commitment behind cooldown")
	dash_cd=0
	dispatch_lasers()
	verify(sniper.locked,"release held lane")
	stun(sniper,21)
	verify(sniper.locked and warning,"committed emitter retains locked aim")
	sandbox_case()
	guard_cd=7
	pressed.guard=true
	step_hero(7)
	verify(guard==11,"buffer boundary registered")
	sandbox_case()
	pressed.guard=true
	step_hero(12)
	verify(failed and not guard and guard_cd,"visible recovery is not defense")
	bullet(center(),Vector2.LEFT,2)
	update_shots()
	verify(hp==6 and not counter,"post-window punishment")
	sandbox_case()
	guard=5
	perfect(null)
	verify(clip==6 and reserve==0,"no shell refill on isolated parry")
	sandbox_case()
	keys.fire=true
	pressed.fire=true
	step_hero()
	var used=clip
	for i in 90:
		if i%20==0: pressed.blade=true
		step_hero()
	verify(clip==used and reserve==0,"no shell refill by switching")


func accept_hint():
	return controls.hint("menu_ok")

func back_hint():
	return controls.hint("menu_back")

func bindings_menu():
	if controls.capture!="": return
	if pressed.back or pressed.pause:
		if not testing: controls.write()
		menu(previous)
		return
	var dx=int(pressed.right)-int(pressed.left)
	if dx and (control_page!=2 or idx==0):
		control_page=posmod(control_page+dx,3)
		controls.pad_page=control_page==1
		controls.last_binding=""
		idx=0
		return
	var bindings=controls.pad if control_page else controls.kb
	var size=6 if control_page==2 else bindings.size()+1
	idx=posmod(idx+int(pressed.down)-int(pressed.up),size)
	if control_page==2:
		if idx==1: controls.left_zone=clampi(controls.left_zone+dx*2,5,75)
		if idx==2: controls.right_zone=clampi(controls.right_zone+dx*2,5,75)
		if idx==3:
			controls.strength=clampi(controls.strength+dx*5,0,100)
			if dx: controls.vibration("guard")
		if pressed.ok and idx==4: controls.defaults()
		if pressed.ok and idx==5:
			if not testing: controls.write()
			menu(previous)
	elif pressed.ok:
		if idx==bindings.size(): menu(previous)
		else:
			controls.capture=bindings.keys()[idx]
			controls.clear()

func draw_bindings():
	panel(34,9,412,252)
	label("<   "+["TASTIERA E MOUSE","CONTROLLER","REGOLAZIONI"][control_page]+"   >",240,20,GOLD,1,true)
	if control_page==2:
		var rows=["CAMBIA PAGINA","ZONA SX      < %02d%% >"%controls.left_zone,"ZONA DX      < %02d%% >"%controls.right_zone,"VIBRAZIONE   < %03d%% >"%controls.strength,"RIPRISTINA PREDEFINITI","INDIETRO"]
		for i in rows.size():
			panel(116,51+26*i,248,20,GOLD if idx==i else INK)
			label(rows[i],240,56+26*i,INK if idx==i else Color.WHITE,1,true)
		label("VIBRAZIONE A ZERO PER DISATTIVARLA",240,218,ICE,1,true)
	else:
		var bindings=controls.pad if control_page else controls.kb
		var first=clampi(idx-5,0,bindings.size()-10)
		for j in 11:
			var i=j+first
			var y=40+j*16
			if i==idx: panel(57,y,366,15,GOLD)
			var k=bindings.keys()[i] if i<bindings.size() else ""
			label(controls.NAMES[k] if k else "INDIETRO",69,y+2,INK if i==idx else Color.WHITE)
			if k: label(controls.text(bindings[k],control_page==1),273,y+2,INK if i==idx else ICE)
		if controls.capture!="":
			label("PREMI IL NUOVO COMANDO    /    ESC ANNULLA",240,226,GOLD,1,true)
		else: label(controls.last_binding if controls.last_binding else accept_hint()+"   RIASSEGNA    /    CONFLITTI SCAMBIATI",240,225,ICE,1,true)
	label("F10 RESET   SU/GIU SCORRI   "+back_hint()+" ESCI",240,244,Color.WHITE,1,true)


func synthetic(c,is_pad,code,down):
	var e
	if is_pad:
		if code<0:
			e=InputEventJoypadMotion.new()
			e.axis=int((-code-1)/2)
			e.axis_value=signf(1 if code%2==0 else -1)*float(down)
		else:
			e=InputEventJoypadButton.new()
			e.button_index=code
			e.pressed=down
	else:
		if code<0:
			e=InputEventMouseButton.new()
			e.button_index=-code
		else:
			e=InputEventKey.new()
			e.keycode=code
		e.pressed=down
	c.feed(e)

func controls_checks():
	var c=preload("res://controls.gd").new()
	c.virtual=true
	c.select(0,"Xbox Controller")
	for pad_test in [false,true]:
		var binding=c.pad if pad_test else c.kb
		for action in binding:
			c.clear()
			synthetic(c,pad_test,binding[action],true)
			var input=c.poll(not action.begins_with("menu_"))
			var active=c.target.length()>.8 if action in ["axl","axr","ayu","ayd"] else input[action.trim_prefix("menu_")]
			synthetic(c,pad_test,binding[action],false)
			var release=c.poll(not action.begins_with("menu_"))
			verify(active and not release.get(action.trim_prefix("menu_"),false) and c.target==Vector2.ZERO,"binding "+("pad " if pad_test else "kb ")+action)
	c.clear()
	synthetic(c,false,KEY_Q,true)
	synthetic(c,false,KEY_Q,false)
	verify(c.poll(true).guard and not c.poll(true).guard,"tap shorter than physics tick")
	c.assign(false,"guard",KEY_E)
	c.assign(true,"blade",JOY_BUTTON_A)
	verify(c.kb.fire==KEY_Q and c.pad.jump==JOY_BUTTON_X,"binding swap")
	c.path="user://ir5_virtual_test.cfg"
	c.right_zone=48
	c.strength=0
	c.write()
	c.defaults()
	c.restore()
	verify(c.kb.guard==KEY_E and c.pad.jump==JOY_BUTTON_X and c.strength==0 and c.right_zone==48,"mapping preferences persisted")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(c.path))
	c.select(0,"DualSense Wireless Controller")
	verify(c.text(0,true)=="CROCE" and c.text(-12,true)=="R2","Sony hints")
	c.clear()
	c.held[1][-6]=.34
	c.poll(true)
	verify(c.target==Vector2.ZERO,"adjustable right dead zone")
	sandbox_case()
	keys.right=true
	stick=Vector2.LEFT
	pressed.fire=true
	step_hero()
	verify(aim.x<0 and shots[4].v.x<0 and face==1 and hero.x>190,"reverse shot while moving")
	pressed.blade=true
	step_hero()
	verify(strike_dir==1,"right stick independent of blade")
	sandbox_case()
	keys.right=true
	keys.lock=true
	mouse_vector=Vector2(-30,60)
	step_hero()
	verify(aim.x<0 and aim.y>0 and face==1 and hero.x>190,"mouse override")
	keys.lock=false
	step_hero()
	verify(aim==Vector2.RIGHT,"release mouse override")
	sandbox_case()
	hero.y=152
	ledge(110,152,130)
	keys.down=true
	pressed.jump=true
	step_hero()
	verify(drop>0 and vel.y>0 and not grounded and buffer==0 and hops==1,"down jump consumes jump once")


const LAB_CHOICES=["SAGOMA","RAZOR","FURIA","IRIDE","BASTIONE","ARPIA","SISMA","REGGENTE","AGO","TRIADE","PRISMA","DOPPIO PARRY","LANCIO AEREO","COPPIA LASER","TRIPLA SALVA","MISTO","MOBILITA","TAGLIO VERTICALE","TAGLIO ORIZZ.","DIAGONALE","PATIBOLO","BRECCIA ROSSA","AVVITAMENTO","POMPA VICINO","POMPA MEDIO","POMPA LONTANO"]
func room_setup():
	stage=0
	score=0
	lives=3
	start_level()
	lab=true
	hero=Vector2(146,228)
	inv=0
	reserve=6
	saw.lab_variant=lab_index-17 if lab_index in range(17,23) else -1
	if lab_index>=23: weapon=0
	banner=0
	items.clear()
	platforms.clear()
	decks.clear()
	ledge(18,135,110)
	ledge(332,122,128)
	if lab_index!=12: ledge(185,163,105)
	input_log.clear()
	move_log.clear()
	room_targets()

func room_targets():
	mobs.clear()
	shots.clear()
	lab_respawn=0
	if lab_index>=17:
		if lab_index<23:
			var j=[0,2,1,7,5,4][lab_index-17]
			spawn(hero.x+(-42 if hero.x>390 else 42),hero.y-(11 if j==4 else 0),j)
		else:
			spawn(146+[26,79,147][lab_index-23],228,1)
		return
	var group=[[0],[0],[1],[2],[3],[4],[5],[6],[7],[8],[9],[0],[1],[7,8],[7,8,9],[7,8,0,4],[]][lab_index]
	if lab_index==16 and lab_aggro: begin_curtain()
	for kind in group:
		if kind>=7:
			var p=[Vector2(393,122),Vector2(70,135),Vector2(236,163)][kind-7]
			spawn(p.x,p.y,kind)
			mobs.back().cd=10
		else:
			var x=211 if lab_index in [0,11,12] else 310
			spawn(x,130 if kind==4 else 228,kind)
			if lab_index in [0,11,12]:
				mobs.back().hp=300
				mobs.back().max=300

func room_menu():
	if pressed.back or pressed.pause:
		menu("play")
		return
	var dx=int(pressed.right)-int(pressed.left)
	idx=posmod(idx+int(pressed.down)-int(pressed.up),12)
	if pressed.ok and idx in [1,2,3,4,9,10]: dx=1
	if dx:
		if idx==1: lab_index=posmod(lab_index+dx,LAB_CHOICES.size())
		if idx==2: lab_aggro=not lab_aggro
		if idx==3: difficulty=posmod(difficulty+dx,LEVELS.size())
		if idx==4: lab_data=not lab_data
		if idx==10: lab_soft=not lab_soft
		if idx==9: weapon=1-weapon
		if idx in [1,2,3,9]:
			var selection=idx
			room_setup()
			menu("labmenu")
			idx=selection
		sound("click")
	if pressed.ok:
		match idx:
			0: menu("play")
			5: room_setup()
			6: menu("moves")
			7: menu("guide")
			8:
				previous="labmenu"
				control_page=int(controls.gamepad)
				controls.pad_page=controls.gamepad
				menu("help")
			11: menu("home")

func draw_room_menu():
	panel(63,8,354,253)
	label("ALLENAMENTO",240,17,GOLD,2,true)
	var items_ui=["COMBATTI","BERSAGLIO    < "+LAB_CHOICES[lab_index]+" >","AGGRESSIVITA < "+("SI" if lab_aggro else "NO")+" >","DIFFICOLTA   < "+LEVELS[difficulty]+" >","DIAGNOSTICA  < "+("SI" if lab_data else "NO")+" >","RIPRISTINA SALA","TECNICHE E COMBO","BESTIARIO","COMANDI","ARMA         < "+LOADOUT[weapon]+" >","VULNERABILI  < "+("SI" if lab_soft or lab_index>=17 and lab_index<23 else "NO")+" >","MENU PRINCIPALE"]
	for i in items_ui.size():
		var y=39+i*16
		panel(84,y,312,16,GOLD if idx==i else INK)
		label(items_ui[i],103,y+3,INK if idx==i else Color.WHITE)
	label("SX/DX CAMBIA   "+accept_hint()+" CONFERMA   "+back_hint()+" GIOCA",240,235,ICE,1,true)

func room_debug(cam):
	if not lab_data: return
	var hurt_box=hero_rect()
	hurt_box.position-=cam
	draw_rect(hurt_box,ICE,false,1)
	for m in mobs:
		var area=foe_box(m)
		area.position-=cam
		draw_rect(area,RED,false,1)
		if m.active and m.type<7 and REACH[m.attack] and not m.spent:
			var r=REACH[m.attack]
			var box=Rect2(m.p-cam-Vector2(r,36),Vector2(r*2,72))
			if m.attack in [0,3,7]:
				box.size.x=r+15
				if m.dir==1: box.position.x=m.p.x-cam.x-15
			draw_rect(box,Color(1,.2,.1,.18))
	for s in shots: draw_circle(s.p-cam,s.radius if not s.damage else 2,Color.YELLOW,false,1)
	if swing:
		var line=blade_line(blade_frame())
		draw_line(line[0]-cam,line[1]-cam,Color(1,.95,.1,.48) if cutting() else Color(.6,.7,.85,.25),12)
	panel(4,65,215,55,Color("101228db"))
	label("POSE %04d   ATT %02d"%[body_frame(),age if swing else 0],11,68,GOLD)
	label("PARRY %02d / CD %02d   INV %02d"%[guard,guard_cd,maxi(inv,maxi(0,dash-11+ROLL[tier]))],11,81)
	label("SCATTO %02d   ARMA %02d"%[dash_cd,cd],11,94)
	label("ATTIVO "+("SI" if cutting() else "NO")+"  BUFFER %02d"%guard_buffer,11,107,ICE)
	panel(260,65,216,55,Color("101228db"))
	label("GOCCE %03d   PARTI %02d"%[fluid.drops.size(),fluid.bits.size()],268,68,RED)
	label("TRACCE %03d  LENTE %d"%[fluid.stains.size(),fluid.glass.size()],268,81)
	var victim=saw.find_target(self)
	label("FUEL %d  VULN %s  CD %02d"%[saw.fuel,"SI" if victim!=null and saw.vulnerable(self,victim) else "NO",saw.cooldown],268,94,GOLD)
	label("SEGA %02d  PROTEZIONE %02d"%[saw.frame,saw.length-saw.frame+saw.freeze_cut if saw.target else saw_safe],268,107,ICE)
	panel(0,240,480,30,INK)
	label("INPUT  "+", ".join(input_log),12,242,ICE)
	label("COMBO  "+" > ".join(move_log),12,255,GOLD)


func nav_tap(button):
	synthetic(controls,true,button,true)
	read_input()
	handle_menu()
	synthetic(controls,true,button,false)
	read_input()

func room_checks():
	controls.select(0,"Xbox Controller")
	controls.clear()
	menu("home")
	for i in 4: nav_tap(JOY_BUTTON_DPAD_DOWN)
	nav_tap(JOY_BUTTON_A)
	verify(lab and mode=="labmenu","enter room using controller events")
	nav_tap(JOY_BUTTON_DPAD_DOWN)
	for j in LAB_CHOICES.size():
		nav_tap(JOY_BUTTON_DPAD_RIGHT)
		verify(lab_index==(j+1)%LAB_CHOICES.size() and (mobs or lab_index==16),"controller room "+LAB_CHOICES[lab_index])
	nav_tap(JOY_BUTTON_DPAD_RIGHT)
	nav_tap(JOY_BUTTON_DPAD_DOWN)
	nav_tap(JOY_BUTTON_A)
	verify(not lab_aggro,"opponent aggression off")
	for i in 100: update_mobs()
	verify(mobs[0].cycle==0 and not mobs[0].wind,"passive target remains idle")
	nav_tap(JOY_BUTTON_A)
	nav_tap(JOY_BUTTON_DPAD_DOWN)
	var before=difficulty
	nav_tap(JOY_BUTTON_DPAD_RIGHT)
	verify(difficulty==(before+1)%LEVELS.size(),"change room difficulty")
	nav_tap(JOY_BUTTON_DPAD_DOWN)
	nav_tap(JOY_BUTTON_A)
	verify(lab_data,"toggle room diagnostics")
	nav_tap(JOY_BUTTON_DPAD_DOWN)
	hp=1
	clip=0
	nav_tap(JOY_BUTTON_A)
	verify(mode=="play" and hp==7 and clip==6 and reserve==6,"restore room resources")
	menu("pause")
	for i in 6: nav_tap(JOY_BUTTON_DPAD_DOWN)
	nav_tap(JOY_BUTTON_A)
	verify(mode=="moves","open room move list")
	for i in Moves.DATA.size()+1: nav_tap(JOY_BUTTON_DPAD_RIGHT)
	verify(idx==0,"controller cycles all moves")
	nav_tap(JOY_BUTTON_B)
	verify(mode=="labmenu","return to room menu")
	nav_tap(JOY_BUTTON_B)
	verify(mode=="play","resume room with pad")
	pad_connection(0,false)
	verify(mode=="labmenu" and not controls.gamepad,"disconnect auto pauses")
	for i in 4:
		var action=i
		sandbox_case()
		pressed.guard=true
		step_hero(1 if action%2==0 else PARRY[tier])
		spawn(210,228,0)
		perfect(mobs[0])
		verify(is_just==(action%2==0) and mobs[0].stun==(58 if is_just else 32),"precision tier "+str(action))
	lab=false
	difficulty=1
	for i in 8:
		sandbox_case()
		hero.y=158
		grounded=false
		var dir=Vector2.RIGHT.rotated(i*PI/4).round()
		keys.up=dir.y<0
		keys.down=dir.y>0
		keys.left=dir.x<0
		keys.right=dir.x>0
		stick=-dir
		pressed.dodge=true
		step_hero()
		verify(dash_axis.is_equal_approx(dir.normalized()) and vel.dot(dir)>0,"directional dash "+str(i))
	sandbox_case()
	pressed.dodge=true
	step_hero(5)
	pressed.heavy=true
	step_hero()
	verify(style==28 and swing,"heavy exit from dash")
	sandbox_case()
	keys.left=true
	pressed.blade=true
	heavy_queue=0
	lockout=3
	step_hero()
	keys.left=false
	keys.right=true
	step_hero(3)
	verify(strike_dir==-1,"stored attack direction")


func input_edge_checks():
	sandbox_case()
	freeze=2
	keys.left=true
	pressed.blade=true
	holding_impact()
	keys.left=false
	keys.right=true
	pressed.blade=false
	holding_impact()
	holding_impact()
	step_hero()
	verify(strike_dir==-1,"hitstop preserves original sword direction")
	sandbox_case()
	pressed.dodge=true
	pressed.guard=true
	pressed.blade=true
	step_hero()
	verify(dash and not guard and not swing,"simultaneous defense priority")
	sandbox_case()
	hero.y=156
	grounded=false
	keys.right=true
	stick=Vector2.DOWN
	pressed.fire=true
	step_hero()
	verify(shots[4].v.y>8 and face==1 and vel.x>0,"independent air shot")
	stick=Vector2.ZERO
	step_hero()
	verify(aim==Vector2.RIGHT,"stick release restores facing")
	for n in 8:
		sandbox_case()
		var dir=Vector2.RIGHT.rotated(n*PI/4).round()
		keys.left=dir.x<0
		keys.right=dir.x>0
		keys.down=dir.y>0
		keys.up=dir.y<0
		stick=-dir
		pressed.blade=true
		step_hero()
		var expected=17 if dir.x and dir.y<0 else (18 if dir.x and dir.y>0 else (6 if dir.y<0 else (7 if dir.y>0 else 0)))
		verify(style==expected and (not dir.x or strike_dir==int(dir.x)),"sword vector "+str(n))
	for level in 4:
		sandbox_case()
		difficulty=level
		for i in 3:
			spawn(35+i*12,235,7+i)
			var m=mobs.back()
			m.wind=3
			m.total=42
			track(m)
		dispatch_lasers()
		var warning_frames=warning
		for i in warning_frames:
			if warning==1:
				keys.left=true
				pressed.dodge=true
				lockout=30
				guard=5
			step_hero()
			tick+=1
			dispatch_lasers()
		verify(shots.size()==3,"three physical rounds "+LEVELS[level])
		for i in 6:
			update_shots()
			step_hero()
		verify(hp==7 and dash_awarded,"one emergency dodge vs three rounds "+LEVELS[level])
	difficulty=1


func reel():
	var seen={}
	var contacts=0
	for attack in Moves.DATA.size():
		sandbox_case()
		for variation in 4:
			hero=Vector2(185,107 if attack in [13,14,15,16,17,18,19,22,23,27] else 228)
			grounded=hero.y==228
			air_budget=3
			vel=Vector2.ZERO
			slash(attack)
			var key=style*4+variant
			var first=1000+key*9+(144 if attack==28 else 0)
			var active_frames=0
			for i in move_length(attack):
				if not swing: break
				var actual=body_frame()
				var drawn=animation_log.get(actual,0)
				queue_redraw()
				await RenderingServer.frame_post_draw
				if animation_log.get(actual,0)<=drawn:
					verify(false,"pose did not reach draw "+str(actual))
				if actual>=first and actual<first+9: seen[key]=true
				if cutting():
					active_frames+=1
					contacts+=1
					if actual!=first+blade_frame(): verify(false,"wrong live contact pose")
				tick+=1
				step_hero()
			verify(active_frames>0,"rendered "+Moves.DATA[attack][0]+" variant "+str(variant)+" active "+str(active_frames))
	verify(seen.size()==116,"all 116 sequences reached draw")
	print("REEL variants=",seen.size()," active frames=",contacts," failures=",failures)
	finish(failures)

