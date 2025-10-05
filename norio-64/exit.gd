extends Area2D

@export var entrance := false
@export var LEVEL : String
@export var DOORID : int



func _ready() -> void:
	#for animationplayer in TRANSITION.get_children(): if animationplayer is AnimationPlayer:
		#animation = animationplayer
	
	#animation.play_backwards("fade")
	set_process(false)
	if DOORID == DoorManager.CUR_DOORID:
		#print("HOLY SHITTT")
		for player in get_parent().get_children():if player.is_in_group("player"):
			player.position = global_position
				

func _process(_delta: float) -> void:
#	if  animation.is_playing() == false:
		get_tree().change_scene_to_file(LEVEL)
		set_process(false)

func OPENTHEEDOORANDLEAVETHESCENE():
	if not entrance:
	#	$Random77.play()
	#	animation.play("fade")
		set_process(true)
