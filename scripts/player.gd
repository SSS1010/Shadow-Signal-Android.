extends CharacterBody3D

@export var walk_speed: float = 4.0
@export var look_sensitivity: float = 0.0025
@export var gravity: float = 9.8

@onready var head: Node3D = $Head
@onready var flashlight: SpotLight3D = $Head/Camera3D/Flashlight

var mobile_move := Vector2.ZERO

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	var keyboard := Vector2.ZERO
	keyboard.x = float(Input.is_key_pressed(KEY_D)) - float(Input.is_key_pressed(KEY_A))
	keyboard.y = float(Input.is_key_pressed(KEY_S)) - float(Input.is_key_pressed(KEY_W))
	var move_input := mobile_move
	if keyboard.length() > 0.1:
		move_input = keyboard.normalized()

	var direction := (transform.basis * Vector3(move_input.x, 0.0, move_input.y)).normalized()
	if direction.length() > 0.01:
		velocity.x = direction.x * walk_speed
		velocity.z = direction.z * walk_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, walk_speed * 5.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, walk_speed * 5.0 * delta)

	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()

func set_mobile_move(value: Vector2) -> void:
	mobile_move = value.limit_length(1.0)

func look_by(delta_pixels: Vector2) -> void:
	rotate_y(-delta_pixels.x * look_sensitivity)
	head.rotate_x(-delta_pixels.y * look_sensitivity)
	head.rotation.x = clamp(head.rotation.x, deg_to_rad(-80), deg_to_rad(80))

func toggle_flashlight() -> void:
	flashlight.visible = not flashlight.visible

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		look_by(event.relative)
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
