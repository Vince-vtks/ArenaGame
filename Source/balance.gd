extends RefCounted

# Simulation steps at 60 Hz. Rows follow Facile / Normale / Difficile / Incubo.
const LOCK = [29, 25, 22, 18]
const FLIGHT = 4.0
const MIN_SPEED = 24.0
const SNIPER = 10
const REVOLVER = 11
const SHOTGUN = 5
const RADII = {
	0:[2,3,4,5], 6:[3,4,5,6], 7:[4,5,6,7], 9:[3,4,5,6], 10:[3,4,5,5]
}
const IMPACT = {
	0:[1,1,1,1], 6:[1,1,2,2], 7:[1,1,1,2], 9:[1,1,1,2], 10:[1,2,2,3]
}
const MELEE = {
	1:[1,1,2,2], 3:[1,1,1,2], 4:[1,1,1,2], 5:[1,2,2,3],
	7:[1,2,2,2], 13:[1,1,2,2], 14:[1,2,2,3]
}
const BOSS_TOUCH = [1,1,1,2]
const WALL = [1,1,2,2]

static func radius(kind,level):
	return RADII.get(kind,RADII[0])[level]

static func injury(kind,level):
	return IMPACT.get(kind,IMPACT[0])[level]

# Move into the player's final reference frame so a fast crossing in either
# direction counts, including the last segment before a projectile exits.
static func contact(rect: Rect2, displacement: Vector2, shot):
	# Slab clipping, normalized time interval [0,1].
	var bounds=rect.grow(shot.radius)
	var start=shot.p-shot.v+displacement
	var motion=shot.v-displacement
	var enter=0.0
	var leave=1.0
	for axis in 2:
		if absf(motion[axis])<0.00001:
			if start[axis]<bounds.position[axis] or start[axis]>bounds.end[axis]: return false
		else:
			var a=(bounds.position[axis]-start[axis])/motion[axis]
			var b=(bounds.end[axis]-start[axis])/motion[axis]
			enter=maxf(enter,minf(a,b))
			leave=minf(leave,maxf(a,b))
			if enter>leave: return false
	return true

const PUMP_SPREAD=[-.288,-.216,-.144,-.072,0,.072,.144,.216,.288]
const PUMP_SPEED=12
const PUMP_LIFE=10
const FIRE_DELAY=[29,52]
const ARC_DAMAGE=3.25
const ARC_SPEED=16
const ARC_LIFE=18
const PARALYSIS=[76,68,76,45,65,41,24,52,48,42]
const RESIST=104

static func pellet(distance):
	if distance<43: return 1.65
	if distance<67: return 1.12
	if distance<81: return .52
	return .12 if distance<112 else 0.0
