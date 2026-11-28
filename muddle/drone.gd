extends CharacterBody2D

@export var splotch: Sprite2D
@onready var squeak: AudioStreamPlayer = $AudioStreamPlayer
const SPEED = 300.0
@export_range(0.0, 1.0) var squeak_chance: float = 0.002
var picked_up: bool = false

func _ready() -> void:
	if Globalization.beeh:
		# changes the sprite for the goat
		$Sprite2D.texture = preload("res://goat.png")
		$Sprite2D.scale *= 5.8
		#imcrine()
func _process(_delta: float) -> void:
	if splotch:
		splotch.global_position = get_global_mouse_position()
func imcrine() -> void:
	if randf() < squeak_chance:
		if not squeak.playing:
			squeak.play()
func _physics_process(delta):
	# makes the behh sound
	if Globalization.beeh:
		imcrine()
	# a flying drone
	const ACCEL = 600.0 #speeding
	const FRICTION = 150.0 #slowing
	const MAX_SPEED = 200.0 #this is so obvious
	const GRAVITY = 250.0 #down without down press
	const THRUST = -400.0 #up #must be more than gravity or gets stuck digging
	const LIFT_FACTOR = 0.7 #dont go down when moving sideways
	const TERMINAL_VELOCITY_UP = -200
	const TERMINAL_VELOCITY_DOWN = 2000
	#no down
	var dir_x = Input.get_axis("ui_left", "ui_right")
	var is_thrusting = Input.is_action_pressed("ui_up")
	
	#sideways
	if dir_x != 0:
		#move toward full speed
		velocity.x = move_toward(velocity.x, dir_x * MAX_SPEED, ACCEL * delta)
	else:
		#slow down
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)
	
	#vertical stuffs
	if is_thrusting:
		velocity.y += THRUST * delta
	
	#terminal velocity
	velocity.y = clampf(velocity.y, TERMINAL_VELOCITY_UP, TERMINAL_VELOCITY_DOWN)
	#sideways lift
	var lift = abs(velocity.x) * LIFT_FACTOR
	var effective_gravity = max(0, GRAVITY - lift)
	
	velocity.y += effective_gravity * delta
	
	#stuck
	if is_on_floor():
<<<<<<< HEAD
		velocity.x = 0
	
	
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = -80 # jump

=======
		velocity.x = 0 # no ground movement
	if velocity.x > 0:
		$AnimatedSprite2D.frame = 2
	elif velocity.x < 0:
		$AnimatedSprite2D.frame = 1
	else:
		$AnimatedSprite2D.frame = 0
		
>>>>>>> 0e300c93a4aecb1c6977479687a08fd25aa78ad5
	move_and_slide()

func _input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var crust = %Crust
		var tile_pos = crust.local_to_map(crust.to_local(get_global_mouse_position()))
		var current_source = crust.get_cell_source_id(tile_pos)
		var drone_pos = crust.local_to_map(crust.to_local(global_position))
		var distance = max(abs(drone_pos.x - tile_pos.x), abs(drone_pos.y - tile_pos.y))
		if distance == 1:
			if not picked_up:
				if current_source == crust.mud_source:
					crust.set_cells_terrain_connect([tile_pos], 0, 0)
					picked_up = true
					splotch.visible=true
			else:
				if current_source == crust.dugmud_source:
					crust.set_cell(tile_pos, crust.mud_source, crust.null_atlas)
					picked_up = false
					splotch.visible=false
