extends RigidBody2D
@onready var border = get_viewport_rect().size
@onready var player : CharacterBody2D = get_node("/root/Node2D/Player")
const laser_l = preload("res://laser.tscn")
var fired = false
var mouse
var trajectory
var pos
var check_pos
var correction

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gravity_scale = 0.0 
	top_level = true
	z_index = -1
	rotation = player.rotation

	mouse = get_global_mouse_position()
	
	#global_position = player.global_position
	global_position = player.getMuzz()
	
	pos = global_position
	trajectory = mouse - pos
	
	fired = true
	visible = true
	
	shoot()
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(_delta: float) -> void:
	#if Input.is_action_pressed("ui_FIRE") and not fired:
		#mouse = get_global_mouse_position()
		#pos = global_position
		#trajectory = mouse - pos
		
		#fired = true
		#visible = true


# USED FOR PHYSICAL GAME-MECHANICS
func _physics_process(delta: float) -> void:
	check_pos = global_position
	# deletes instance as soon as it leaves the screen-borders
	# JUST FOR PERFORMANCE!!!!
	# otherwise the lasers would just keep flying outside the screen --> calculations stack up!!
	if check_pos.x > border.x or check_pos.x < 0:
		self.queue_free()
	elif check_pos.y > border.y or check_pos.y < 0:
		self.queue_free()

		
	
func shoot() -> void:	
	if trajectory.length() != 0:
		# linear_velocity moves rigidBody along vector/axis
		# move_and_collide would be wrong!!!
	
		linear_velocity = trajectory.normalized() * 800.0
		
			
		
		
		
	
		
