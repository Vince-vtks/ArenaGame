extends RefCounted

# Positive key codes, negative mouse buttons. Negative pad codes are signed half axes.
const KB={"left":KEY_A,"right":KEY_D,"up":KEY_W,"down":KEY_S,"jump":KEY_SPACE,
	"dodge":KEY_SHIFT,"duck":KEY_CTRL,"blade":-1,"heavy":-2,"guard":KEY_Q,
	"fire":KEY_E,"reload":KEY_R,"lock":KEY_ALT,"pause":KEY_ESCAPE,"run":KEY_F,
	"saw":KEY_V,"nova":KEY_C,"full":KEY_F11,"reset":KEY_T,"diag":KEY_G,"menu_up":KEY_UP,"menu_down":KEY_DOWN,"menu_left":KEY_LEFT,"menu_right":KEY_RIGHT,"menu_ok":KEY_ENTER,"menu_back":KEY_ESCAPE}
const PAD={"left":-1,"right":-2,"up":-3,"down":-4,"jump":JOY_BUTTON_A,
	"dodge":JOY_BUTTON_RIGHT_SHOULDER,"duck":-10,"blade":JOY_BUTTON_X,
	"heavy":JOY_BUTTON_Y,"guard":JOY_BUTTON_LEFT_SHOULDER,"fire":-12,
	"reload":JOY_BUTTON_B,"pause":JOY_BUTTON_START,"run":JOY_BUTTON_LEFT_STICK,
	"saw":JOY_BUTTON_DPAD_LEFT,"nova":JOY_BUTTON_RIGHT_STICK,"full":JOY_BUTTON_BACK,"reset":JOY_BUTTON_DPAD_UP,
	"diag":JOY_BUTTON_DPAD_DOWN,"axl":-5,"axr":-6,"ayu":-7,"ayd":-8,"menu_up":11,"menu_down":12,"menu_left":13,"menu_right":14,"menu_ok":0,"menu_back":1}
const NAMES={"left":"SINISTRA","right":"DESTRA","up":"SU","down":"GIU","jump":"SALTO","dodge":"SCHIVATA","duck":"ACCOVACCIATI","blade":"LEGGERO","heavy":"PESANTE","guard":"PARRY","fire":"SPARO","reload":"RICARICA","lock":"MIRA MOUSE","pause":"PAUSA","run":"CORSA","saw":"MOTOSEGA","nova":"IMPULSO","full":"SCHERMO","reset":"RIPRISTINO SALA","diag":"DATI SALA","axl":"MIRA SINISTRA","axr":"MIRA DESTRA","ayu":"MIRA SU","ayd":"MIRA GIU","menu_up":"MENU SU","menu_down":"MENU GIU","menu_left":"MENU SX","menu_right":"MENU DX","menu_ok":"CONFERMA","menu_back":"INDIETRO"}
const XB=["A","B","X","Y","VIEW","GUIDE","START","LS","RS","LB","RB","PAD SU","PAD GIU","PAD SX","PAD DX"]
const PS=["CROCE","CERCHIO","QUADRATO","TRIANGOLO","SHARE","PS","OPTIONS","L3","R3","L1","R1","PAD SU","PAD GIU","PAD SX","PAD DX"]
var kb=KB.duplicate()
var pad=PAD.duplicate()
var held=[{},{}]
var taps=[{},{}]
var device=-1
var gamepad=false
var sony=false
var left_zone=24
var right_zone=26
var strength=65
var capture=""
var pad_page=false
var blocked=false
var last_binding=""
var target=Vector2.ZERO
var path="user://comandi-carnage-develop.cfg"
var virtual=false

func defaults():
	kb=KB.duplicate()
	pad=PAD.duplicate()
	left_zone=24
	right_zone=26
	strength=65

func write():
	var cfg=ConfigFile.new()
	for k in ["kb","pad","strength","left_zone","right_zone"]:
		cfg.set_value("mapping",k,get(k))
	return cfg.save(path)==OK

func restore():
	var cfg=ConfigFile.new()
	if cfg.load(path)!=OK: return
	for k in ["kb","pad"]:
		var stored=cfg.get_value("mapping",k,{})
		if stored is Dictionary:
			for action in get(k):
				if typeof(stored.get(action))==TYPE_INT: get(k)[action]=stored[action]
	strength=clampi(cfg.get_value("mapping","strength",65),0,100)
	left_zone=clampi(cfg.get_value("mapping","left_zone",24),5,75)
	right_zone=clampi(cfg.get_value("mapping","right_zone",26),5,75)

func clear():
	held=[{},{}]
	taps=[{},{}]
	target=Vector2.ZERO

func select(id,title):
	if id!=device:
		held[1].clear()
		taps[1].clear()
	device=id
	var name=title.to_lower()
	sony="sony" in name or "playstation" in name or "ps4" in name or "ps5" in name or "dual" in name or "wireless controller" in name

func text(code,is_pad):
	if not is_pad:
		if code<0: return {1:"MOUSE SX",2:"MOUSE DX",3:"MOUSE CENTRO"}.get(-code,"MOUSE "+str(-code))
		return OS.get_keycode_string(code).to_upper()
	if code<0:
		if code==-10: return "L2" if sony else "LT"
		if code==-12: return "R2" if sony else "RT"
		var names=["LS SX","LS DX","LS SU","LS GIU","RS SX","RS DX","RS SU","RS GIU"]
		return names[-code-1] if code>=-8 else "ASSE "+str(-code)
	return (PS if sony else XB)[code] if code<XB.size() else "PAD "+str(code)

func hint(action):
	if gamepad and pad.has(action): return text(pad[action],true)
	return text(kb.get(action,0),false)

func assign(which,action,code):
	var bindings=pad if which else kb
	if not bindings.has(action): return
	for k in bindings:
		if bindings[k]==code and k!=action and k.begins_with("menu_")==action.begins_with("menu_"):
			bindings[k]=bindings[action]
			break
	bindings[action]=code

func feed(event):
	var is_pad=event is InputEventJoypadButton or event is InputEventJoypadMotion
	var p=int(is_pad)
	var code=0
	var amount=0.0
	if event is InputEventKey:
		if event.echo: return
		code=event.keycode
		amount=float(event.pressed)
	elif event is InputEventMouseButton:
		code=-event.button_index
		amount=float(event.pressed)
	elif event is InputEventJoypadButton:
		code=event.button_index
		amount=float(event.pressed)
	elif event is InputEventJoypadMotion:
		var base=-1-event.axis*2
		code=base-int(event.axis_value>0)
		amount=absf(event.axis_value)
		if event.device!=device and amount<.45: return
		held[1][base-1 if code==base else base]=0.0
	elif event is InputEventMouseMotion:
		if event.relative.length()>2 and held[0].get(kb.lock,0): gamepad=false
		return
	else: return
	if is_pad and device!=event.device:
		select(event.device,Input.get_joy_name(event.device))
	if amount>.45: gamepad=is_pad
	if capture!="":
		if amount>.65:
			if (not is_pad and code==KEY_ESCAPE and capture not in ["pause","menu_back"]) or (is_pad and code==JOY_BUTTON_B and not pad_page):
				capture=""
			elif pad_page==is_pad:
				assign(is_pad,capture,code)
				last_binding=NAMES[capture]+"   "+text(code,is_pad)
				capture=""
				write()
			if capture=="":
				clear()
				blocked=true
		return
	if amount>.5 and held[p].get(code,0.0)<=.5 and (not event is InputEventJoypadMotion or event.axis>=4):
		taps[p][code]=true
	held[p][code]=0.0 if not is_pad and code in [-4,-5,-6,-7] else amount

func value(p,code):
	return 1.0 if taps[p].has(code) else held[p].get(code,0.0)

func vector_for(a,b,c,d,zone):
	var v=Vector2(value(1,pad[b])-value(1,pad[a]),value(1,pad[d])-value(1,pad[c]))
	if v.length()<zone*.01: return Vector2.ZERO
	return v.limit_length()

func poll(playing):
	var result={}
	var direction=vector_for("left","right","up","down",left_zone)
	target=vector_for("axl","axr","ayu","ayd",right_zone)
	if direction: direction=Vector2.RIGHT.rotated(round(direction.angle()/(PI/4))*(PI/4)).round()
	for k in kb:
		if k.begins_with("menu_"): continue
		result[k]=value(0,kb[k])>.45 or (pad.has(k) and k not in ["left","right","up","down"] and value(1,pad[k])>.45)
	result.left=result.left or direction.x<0
	result.right=result.right or direction.x>0
	result.up=result.up or direction.y<0
	result.down=result.down or direction.y>0
	result.ok=false
	result.back=false
	if not playing:
		for key in ["up","down","left","right"]:
			var nav="menu_"+key
			result[key]=value(0,kb[nav])>.45 or value(1,pad[nav])>.45 or (key=="up" and direction.y<0) or (key=="down" and direction.y>0) or (key=="left" and direction.x<0) or (key=="right" and direction.x>0)
		result.ok=value(0,kb.menu_ok)>.45 or value(1,pad.menu_ok)>.45
		result.back=value(0,kb.menu_back)>.45 or value(1,pad.menu_back)>.45
		result.pause=value(1,JOY_BUTTON_START)>0 and not JOY_BUTTON_START in [pad.menu_up,pad.menu_down,pad.menu_left,pad.menu_right,pad.menu_ok,pad.menu_back]
		result.full=false
	if blocked or capture!="":
		for k in result: result[k]=false
		blocked=false
	taps=[{},{}]
	return result

func vibration(pattern):
	var profile={"saw":[.88,.75,.32],"light":[.32,.08,.048],"heavy":[.68,.78,.105],"damage":[.85,1.0,.19],"fire":[.1,.94,.13],"guard":[.92,.17,.08],"perfect":[1.0,.63,.142],"dash":[.35,.2,.04]}[pattern]
	if not virtual and device>=0 and gamepad and strength:
		Input.start_joy_vibration(device,profile[0]*strength*.01,profile[1]*strength*.01,profile[2])
	return profile

