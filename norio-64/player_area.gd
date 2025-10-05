extends Area2D

@onready var MAINSCENE : Node2D = get_tree().get_current_scene()
@onready var PLAYER : CharacterBody2D = get_parent()
var DEATHTIMER : Timer
var DEATHPOSITION : Vector2
var LIMB_MANAGER
var Sprite : AnimatedSprite2D
#var  deadsfx : AudioStreamPlayer2D
#var particles : Node2D
#var Cam : Camera2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in PLAYER.get_children():
		match child.name:
			"DeathCoolDown": DEATHTIMER = child
			"Sacrifice_Script" : LIMB_MANAGER = child
			"Sprite2D": Sprite = child
			#"sfx_dead" : deadsfx = child
			#"ParticleManager" : particles = child
			#"Camera2D" : Cam = child

func StartDeath():
	if DEATHTIMER.time_left == 0:
	#	Cam.ScreenShake(10,4,0.1)
	#	deadsfx.play()
		DEATHPOSITION = global_position
		DEATHTIMER.start()
		PLAYER.visible = false
	#	particles.DeathParticle()

func Retard():
	#print("well ok then")
	PLAYER.position = PLAYER.checkpointpos
	PLAYER.velocity = Vector2(0,0)
	PLAYER.visible = true
	LIMB_MANAGER.bodyparts = 3
	Sprite.play("default")

	for stuff in MAINSCENE.get_children():
		if stuff.is_in_group("part"):
			stuff.queue_free()
		if stuff.is_in_group("refill"):
			stuff.visible = true
		#	stuff.ReOpen()
	#	if stuff.is_in_group("refill"):
		#	if stuff.refill != stuff.refillamount: stuff.refill = 0
	#	if stuff.is_in_group("spike_activate"):
		#	stuff.Reset()
#	"""
func _on_death_cool_down_timeout() -> void:
	Retard()


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("SPIKE"): StartDeath()
	if area.is_in_group("refill") and area.visible :
		area.visible = false
		LIMB_MANAGER.bodyparts += 1
		LIMB_MANAGER.changesprite()
		
	if area.is_in_group("exit"):print("leave")
	if area.is_in_group("exit"):
		if not area.entrance:
			area.OPENTHEEDOORANDLEAVETHESCENE()
		#	Exit(area)
