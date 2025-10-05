extends Node2D

@onready var PLAYER = get_parent()

@onready var PART = preload("res://arm.tscn")

var Sprite : AnimatedSprite2D
var death : Node2D
var PART_instance

var bodyparts := 3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in PLAYER.get_children():
		match child.name:
			"Sprite2D": Sprite = child
			"Area2D" : death = child

# Called every frame. 'delta' is the elapsed time since the previous frame.

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Aim") and bodyparts > 0 and $PlaceCoolDown.time_left == 0:
		$PlaceCoolDown.start()
		$Death.play()
		bodyparts -= 1
		changesprite()
		print(bodyparts)
		PART_instance = PART.instantiate()
		PART_instance.get_child(2).emitting = true
		get_parent().get_parent().add_child(PART_instance)
		PART_instance.global_position = Vector2(PLAYER.global_position.x,PLAYER.global_position.y + 50)
	if Input.is_action_just_pressed("Aim") and bodyparts == 0 and $PlaceCoolDown.time_left == 0:
		death.StartDeath()
	#else: 
	#	Sprite.play("default")

func changesprite():
	
	if bodyparts == 2: 
			Sprite.play("BITCH")
	elif bodyparts == 1: Sprite.play("second")
	elif bodyparts == 0: Sprite.play("last")
	elif bodyparts == 3: Sprite.play("default")
