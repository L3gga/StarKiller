extends RigidBody2D
@onready var sprite : Sprite2D = get_node("Sprite2D")
@onready var player : CharacterBody2D = get_node("/root/Node2D/CharacterBody2D")
@onready var collider : Area2D = get_node("collider")
@onready var border = get_viewport_rect().size
var move 
var orPos = global_position

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#move = global_position.direction_to(get_global_mouse_position())
	move = global_position.direction_to(player.global_position)
	top_level = true
	gravity_scale = 0.0
	linear_velocity = move.normalized() * 200.0
	
	collider.body_entered.connect(func(catcher): self.queue_free());
	
func setGrav(grav):
	gravity_scale = grav

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var currPos = global_position
	
	sprite.rotation_degrees += 50 * delta
	#move = global_position.direction_to(get_global_mouse_position())
	

	# checks if asteroid is outside of screen
	# subtracts original vec from current 
	if currPos.y > border.y + 200 or currPos.y < 0 - 200:
		self.queue_free()
		
		#var reset = orPos - currPos
		#translate(reset) # translates asteroid to nirvana !!!!!!
		
