# GRUNDLEGENDER AUFBAU EINES MOVEMENT-SRIPTS IN GDSCRIPT
# Geschwindigkeits-values
# get_input Methode die auf basis von Inputs geschwindigkeit und richtungsvektoren der Bewegung/Transformation berechnet
# move_and_slide call der die Bewegung mit vorher durch get_input initialisierten Werten "ausführt"

extends CharacterBody2D

@export var speed = 300
@export var rotation_speed = 1.5
@onready var muzz_l : Sprite2D = get_node("muzzle_l")
@onready var muzz_r : Sprite2D = get_node("muzzle_r")
var muzz_pos_l
var muzz_pos_r
var frame_counter = 1


const laser_l = preload("res://laser.tscn")
var rotation_direction = 0

func _ready() -> void:
	z_index = 1
	
func getAmmo():
	return frame_counter
	
# GETTER FOR MUZZLE POSITION
# laser needs this position to instantiate in front of the guns	
func getMuzz():
	var muzz_pos = muzz_pos_l
	var z_vec = muzz_pos_l - muzz_pos_r
	muzz_pos -= z_vec / 2
	return muzz_pos
	

func get_input(delta):
	# gets directional vector from Input-obj (whcih key is pressed?)
	# defines the rotatinal direction (left/right)
	var input_direction := Input.get_axis("ui_up", "ui_down")
	var input_horizontal := Input.get_axis("ui_right", "ui_left")
	var rad1 = 90.0 * PI / 180.0
	var rad2 = 270.0 * PI / 180.0
	var rad3 = 180.0 * PI / 180.0
	var localVec
	# global_position of obj
	# direction_to calculates the vector towards the mouse-position (mouse - obj)
	var playerAngel = global_position.direction_to(get_global_mouse_position())

	
	# MOVEMENT
	look_at(get_global_mouse_position())  
	if input_direction < 0:
		velocity = velocity.lerp((playerAngel *speed), 10.0 * delta)
	if input_direction > 0:
		localVec = playerAngel.rotated(rad3)
		velocity = velocity.lerp((localVec * speed), 10.0 * delta)
	if input_horizontal < 0:
		localVec = playerAngel.rotated(rad2)
		velocity = velocity.lerp((localVec * speed), 10.0 * delta)
	if input_horizontal > 0:
		localVec = playerAngel.rotated(rad1)
		velocity = velocity.lerp((localVec * speed), 10.0 * delta)
	elif !input_direction and !input_horizontal:
		velocity.x = 0
		velocity.y = 0

	# SHOOTING
	if Input.is_action_pressed("ui_FIRE"):
		
		muzz_l.visible = true
		muzz_r.visible = true
		
		
		## MAYBE PUTTING THS IN THE LASER-SCRIPT IS THE BETTER/CLEANER APPROACH
		if frame_counter == 1:
			frame_counter += 1
			var newLaser_l = laser_l.instantiate()
			print(newLaser_l.position)
			print(muzz_l.position)
			self.add_child(newLaser_l)
			newLaser_l.scale *= 0.5
		if frame_counter == 5:
			frame_counter = 1
			print("we got here")
		else: 
			frame_counter += 1
			
		
	else:
		muzz_l.visible = false
		muzz_r.visible = false	
	

func _physics_process(delta):
	get_input(delta)
	muzz_pos_l = muzz_l.global_position
	muzz_pos_r = muzz_r.global_position
	# defines the rotational vector via the directional vector, rotations_speed value and delta(?)
	move_and_slide()
