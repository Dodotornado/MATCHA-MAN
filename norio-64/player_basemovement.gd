extends CharacterBody2D

#SIGNALS
signal LandedSignal
signal MovingSignal(direction : bool)
signal StopSignal
signal JumpSignal
signal Velocity_InAir_Signal
signal FallingSignal

#STATS
@export var SPEED := 400
var CUR_SPEED := 0.0
@export var JUMP_VELOCITY := -550.0
@onready var CUR_JUMP_VELOCITY := JUMP_VELOCITY
@export var SPEED_ACCEL := 10
@export var FALLSPEED := 30
@export var COYOTETIME := 0.1
@export var JUMPCHECKTIME := 0.15
@onready var CUR_JUMPCHECKTIME := 0.0
@onready var CUR_COYOTETIME := 0.0
@export var MAX_FALL_VELOCITY : int
#STATES
var moveleft := false
var moving := false
var was_on_floor = false
var increase_height_coyote := false
@onready var checkpointpos := self.position

func Move(delta):
	moving = true
	emit_signal("MovingSignal", moveleft)
	#INCREASE SPEED SO IT FEEL PRETTY GOOD
	if CUR_SPEED < SPEED:
		CUR_SPEED += SPEED_ACCEL
		
	var DELTA_and_SPEED : float = (CUR_SPEED) * delta
	position.x += (-DELTA_and_SPEED if moveleft else DELTA_and_SPEED) * (1.0 if is_on_floor() else 1.2) 
	if $Walk and not $Walk.playing and is_on_floor():
		$Walk.play()
	$Sprite2D.flip_h = moveleft
func JumpCut():
	CUR_JUMP_VELOCITY = 0

func Jump():
	$Jump.play()
	emit_signal("JumpSignal")
	velocity.y = (CUR_JUMP_VELOCITY) * ((1.05 if CUR_COYOTETIME > 0.04 else 1.3) if increase_height_coyote  else 1.0)
	LedgePush()

func Land():
	increase_height_coyote = false
	emit_signal("LandedSignal")
	was_on_floor = true


func LedgePush():
	if not $Ledge_Push_Checks/Outer_R.is_colliding() and $Ledge_Push_Checks/Outer_L.is_colliding():
		position.x += 5
	elif not $Ledge_Push_Checks/Outer_L.is_colliding() and $Ledge_Push_Checks/Outer_R.is_colliding():
		position.x -= 5

func Gravity(delta : float):
	velocity += get_gravity() * delta 
	if velocity.y < MAX_FALL_VELOCITY: velocity.y += FALLSPEED
	else:  velocity.y = MAX_FALL_VELOCITY 
	was_on_floor = false

func OnFloor():
	velocity.x = 0 
	CUR_COYOTETIME = COYOTETIME

func _physics_process(delta: float) -> void:
	if not visible:
		return
	
	if velocity.y > 500: #falling
		emit_signal("FallingSignal")
	
	if not is_on_floor():
		Gravity(delta)
	else:
		CUR_JUMP_VELOCITY = JUMP_VELOCITY
		if not was_on_floor: Land()
	#COYOTE:
	if CUR_COYOTETIME > 0 and CUR_JUMPCHECKTIME > 0:
		Jump()
	
	if Input.is_action_pressed("WalkRight"):
		moveleft = false
		Move(delta)
	if Input.is_action_pressed("WalkLeft"):
		moveleft = true
		Move(delta)
	
	if Input.is_action_just_released("WalkLeft") or Input.is_action_just_released("WalkRight"):
		CUR_SPEED = CUR_SPEED / 5 
		moving = false
		emit_signal("StopSignal")
	
	if Input.is_action_just_pressed("WalkLeft") or Input.is_action_just_pressed("WalkRight"):
		velocity.x /= 4 
	
	move_and_slide()

func _process(delta: float) -> void:
	if not visible:
		return
	CUR_JUMPCHECKTIME -= delta
	CUR_COYOTETIME -= delta
	
	if is_on_floor():
		OnFloor()
	else:
		if velocity.x != 0: emit_signal("Velocity_InAir_Signal")

func _input(_event: InputEvent) -> void:
	#do jump memory
	
	if Input.is_action_just_pressed("Jump"):
		if velocity.y != 0: increase_height_coyote= true
		CUR_JUMPCHECKTIME = JUMPCHECKTIME
	
	if Input.is_action_just_released("Jump"):
		JumpCut()

func DisableAll():
	set_process(false)
	set_process_input(false)
	set_physics_process(false)

func EnableAll():
	CUR_SPEED = SPEED
	velocity.x = 0
	set_process(true)
	set_process_input(true)
	set_physics_process(true)
