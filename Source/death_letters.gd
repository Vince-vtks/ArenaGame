extends RefCounted

# Original, hand-plotted outlines in the 480 x 270 pixel grid.
# Counters are cut out before the jagged rim, pits and wet highlights.
const CENTER=Vector2(157,50)
const TIPS=[[20,106,13,28],[49,92,17,44],[112,111,12,22],[128,86,20,37],
	[156,96,10,26],[199,102,17,33],[247,105,14,30],[281,87,20,36]]
const LETTERS=[
	[5,10,13,5,45,4,43,7,61,6,76,15,85,32,86,48,79,63,73,68,76,68,65,80,56,81,51,95,48,96,45,84,38,86,34,99,29,84,24,90,21,111,18,109,14,88,9,83,8,66,4,53,7,54,4,30],
	[96,8,113,6,128,3,136,8,135,31,132,34,135,33,133,66,130,88,126,91,123,80,119,82,113,116,110,114,106,93,99,84,96,57,99,59,94,46],
	[145,10,150,6,187,6,198,3,216,7,214,21,209,29,188,28,180,31,183,38,201,38,208,42,206,57,202,60,182,56,178,61,182,66,215,65,218,69,214,82,209,91,205,85,202,91,200,107,197,105,192,87,182,87,177,96,173,81,166,83,161,99,156,100,153,90,147,86,148,72,144,63,146,34,149,32,145,30],
	[227,8,237,3,255,5,274,4,286,9,283,12,291,10,304,20,310,32,308,46,305,49,309,47,303,63,294,74,286,78,282,92,279,91,275,82,267,83,261,98,257,86,251,90,249,110,245,109,242,93,233,86,231,69,226,52,229,50,225,22]]
const HOLES=[
	[37,30,43,28,52,33,56,43,50,54,42,59,38,55,39,47],
	[259,30,266,29,275,34,278,41,274,50,263,58,260,55,262,47]]

static func fill(mask,points,color):
	var poly=PackedVector2Array()
	for i in range(0,points.size(),2):
		poly.append(Vector2(points[i],points[i+1]))
	for y in 120:
		var cuts=[]
		var a=poly[-1]
		for b in poly:
			if (a.y<=y)!=(b.y<=y):
				cuts.append(roundi(a.x+(y-a.y)*(b.x-a.x)/(b.y-a.y)))
			a=b
		cuts.sort()
		for j in range(0,cuts.size(),2):
			for x in range(cuts[j],cuts[j+1]): mask.set_pixel(x,y,color)

static func word():
	var mask=Image.create(316,120,false,Image.FORMAT_RGBA8)
	var clear=Color(0,0,0,0)
	for points in LETTERS: fill(mask,points,Color.WHITE)
	for points in HOLES: fill(mask,points,clear)
	var rng=RandomNumberGenerator.new()
	rng.seed=1779
	for i in 76:
		var x=rng.randi_range(5,309)
		var y=rng.randi_range(6,84)
		var size=1 if i%7 else 2
		mask.fill_rect(Rect2i(x,y,size,size+int(i%11==0)),clear)
	var img=Image.create(316,120,false,Image.FORMAT_RGBA8)
	var border=Color("180316")
	var deep=Color("700021")
	var shade=Color("a10223")
	var middle=Color("da091e")
	var warm=Color("f71924")
	var shine=Color("ff5842")
	for y in range(2,118):
		for x in range(2,314):
			if mask.get_pixel(x,y).a==0:
				if mask.get_pixel(x-2,y).a or mask.get_pixel(x+2,y).a or mask.get_pixel(x,y-2).a or mask.get_pixel(x,y+2).a:
					img.set_pixel(x,y,border)
				continue
			var grain=y+sin(x*.14)*4+sin(x*1.6)*1.5+rng.randf_range(-3,3)
			var c=warm if grain<46 else (middle if grain<71 else shade)
			if not mask.get_pixel(x,y+2).a: c=deep
			elif not mask.get_pixel(x+2,y).a: c=shade
			elif not mask.get_pixel(x,y-1).a or not mask.get_pixel(x-1,y).a: c=shine
			elif rng.randf()<.023: c=middle if y<50 else shade
			img.set_pixel(x,y,c)
	return ImageTexture.create_from_image(img)

# Pixel sprites for the detached visor, pauldron, boot and shell shards.
const SHARDS=[
	["...kkkkkkkk...","..kwwaaafffk..",".kwaccfffbffk.",".kaacffbbffbk.","kacffffbffbbbk","kffkkkkkkkkkbk","kfkrwwyyyyrkbk",".kbkrrrkkkbbk.",".kbkkkaaccbkk.","..kbkaffffbk..","...kkbkbkbk...",".....kkkkk...."],
	["..kkkkkkkk.",".kwawwaaack","kaccaccccfk","kccffbfffkk","kfbbyyyybk.",".kffbrrbk..","..kkkkkk..."],
	["...kkkkk..","..kawack..","..kccfbk..","..kfffbkk.","..kbbbcack","kkwfffbffk","kffffffbbk","kkkkkkkkkk"],
	[".kkk...","kwwakk.","kaccffk",".kffbk.","..kbk..","...k..."]]

static func armor():
	var palette={"k":"110f23","w":"fff2dc","a":"78fdea","c":"4397a4","f":"3b485f","b":"211f37","r":"eb3023","y":"ffca51"}
	var result=[]
	for shape in SHARDS:
		var img=Image.create(shape[0].length(),shape.size(),false,Image.FORMAT_RGBA8)
		for y in shape.size():
			for x in shape[y].length():
				var ch=shape[y][x]
				if ch in palette: img.set_pixel(x,y,Color(palette[ch]))
		result.append(ImageTexture.create_from_image(img))
	return result
