extends Node2D
@onready var ammo_count : RichTextLabel = get_node("RichTextLabel")
@onready var player : CharacterBody2D = get_node("Player")
@onready var asteroid_org : RigidBody2D = get_node("RigidBody2D")
var ast = preload("res://asteroid.tscn")
var ast_pos 
var ammo 
var frame_count = 0
var rng = RandomNumberGenerator.new()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = -1
	
	ammo = 1000
	ast_pos = asteroid_org.global_position
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	frame_count += 1
	if Input.is_action_pressed("ui_FIRE") and player.getAmmo() == 1:
		ammo -= 1
	ammo_count.text = str(ammo)	
	
	if frame_count == 1:
		var new_ast = ast.instantiate()
		new_ast.global_position = ast_pos # fucks with move-vector if set after add_child !!!
		
		var random = rng.randf_range(-100.0, 100.0)
		new_ast.global_position.x += random
		self.add_child(new_ast)
		new_ast.gravity_scale = 0.0
		
	
	if frame_count == 180:
		frame_count = 0
	else:
		frame_count += 1
