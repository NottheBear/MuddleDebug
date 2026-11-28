# started making @ 18:20 gmt -3 11/28/26
# lets see how much time it takes
extends CharacterBody2D
# from 5 thru 14 its only vars
@export var speed: float = 40.0
@export var muds_source_id: int = 0
@export var cave_map_scene: PackedScene
var cave_map: TileMapLayer
@onready var squeak: AudioStreamPlayer2D = $AudioStreamPlayer2D
@export_range(0.0, 1.0) var squeak_chance: float = 0.3
@onready var sprite: Sprite2D = $Sprite2D
@onready var timer: Timer = $Timer
var direction: Vector2 = Vector2.ZERO


func _ready() -> void:
	timer.timeout.connect(change_dirs)
	change_dirs()
	


func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Horizontal movement only
	velocity.x = direction.x * speed

	move_and_slide()

func can_walk(pos: Vector2) -> bool: # checks if the ratty rat can walk :P
	if cave_map == null:
		return false
	
	var local_pos = cave_map.to_local(pos)
	var cell = cave_map.local_to_map(local_pos)
	
	return cave_map.get_cell_source_id(cell) == muds_source_id

func change_dirs(): # change directions for short
	var dirs = [ # directions
		Vector2.UP,
		Vector2.DOWN,
		Vector2.LEFT,
		Vector2.RIGHT,
		Vector2.ZERO
	]
	
	if direction != Vector2.ZERO: # im not gonna explain ts to u like ur five
		if randf() < squeak_chance:
			if not squeak.playing:
				squeak.pitch_scale = randf_range(0.85, 1.15)
				squeak.play()
	direction = dirs.pick_random()
	timer.start(randf_range(0.8, 2.5))
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true
	
	
