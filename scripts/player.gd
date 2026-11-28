extends CharacterBody3D
@export var walk_speed := 3.2
@export var sprint_speed := 6.2
@export var look_sensitivity := 0.0025
@export var gravity := 9.8
@onready var head: Node3D = $Head
@onready var flashlight: SpotLight3D = $Head/Camera3D/Flashlight
@onready var horror_audio: Node = get_parent().get_node("HorrorAudio")
var mobile_move := Vector2.ZERO
var sprinting := false
var noise_level := 0.0
var footstep_timer := 0.0
var view_time := 0.0
var arms_node: Node3D
var arms_home := Vector3(0.0, -0.34, -0.58)

func _ready() -> void:
 Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
 _build_player_hands()

func _add_capsule(parent: Node3D, start: Vector3, finish: Vector3, radius: float, material: Material) -> void:
 var direction := finish - start
 var length := direction.length()
 if length < 0.001:
  return
 var mesh_instance := MeshInstance3D.new()
 var capsule := CapsuleMesh.new()
 capsule.radius = radius
 capsule.height = length + radius * 2.0
 capsule.radial_segments = 12
 capsule.rings = 6
 mesh_instance.mesh = capsule
 mesh_instance.material_override = material
 mesh_instance.position = (start + finish) * 0.5
 mesh_instance.quaternion = Quaternion(Vector3.UP, direction.normalized())
 parent.add_child(mesh_instance)

func _add_sphere(parent: Node3D, at: Vector3, dimensions: Vector3, material: Material) -> void:
 var mesh_instance := MeshInstance3D.new()
 var sphere := SphereMesh.new()
 sphere.radius = 0.5
 sphere.height = 1.0
 sphere.radial_segments = 16
 sphere.rings = 8
 mesh_instance.mesh = sphere
 mesh_instance.material_override = material
 mesh_instance.position = at
 mesh_instance.scale = dimensions
 parent.add_child(mesh_instance)

func _build_player_hands() -> void:
 arms_node = Node3D.new()
 arms_node.name = "FirstPersonHands"
 arms_node.position = arms_home
 $Head/Camera3D.add_child(arms_node)

 var skin := StandardMaterial3D.new()
 skin.albedo_color = Color(0.58, 0.37, 0.25, 1.0)
 skin.roughness = 0.82
 var sleeve := StandardMaterial3D.new()
 sleeve.albedo_color = Color(0.055, 0.065, 0.075, 1.0)
 sleeve.roughness = 0.94

 for side in [-1.0, 1.0]:
  var shoulder := Vector3(side * 0.43, -0.34, 0.28)
  var elbow := Vector3(side * 0.29, -0.20, 0.02)
  var wrist := Vector3(side * 0.17, -0.10, -0.19)
  _add_capsule(arms_node, shoulder, elbow, 0.075, sleeve)
  _add_capsule(arms_node, elbow, wrist, 0.058, sleeve)
  _add_capsule(arms_node, wrist, wrist + Vector3(0, 0, -0.055), 0.045, skin)
  var palm_center := wrist + Vector3(0, -0.005, -0.095)
  _add_sphere(arms_node, palm_center, Vector3(0.105, 0.105, 0.055), skin)
  for finger in range(4):
   var spread := (float(finger) - 1.5) * 0.027
   var base := palm_center + Vector3(spread, -0.006, -0.025)
   var tip := base + Vector3(spread * 0.16, -0.005, -0.085 + abs(float(finger) - 1.5) * 0.012)
   _add_capsule(arms_node, base, tip, 0.012, skin)
  var thumb_base := palm_center + Vector3(-side * 0.047, 0.005, -0.005)
  var thumb_tip := thumb_base + Vector3(-side * 0.045, -0.005, -0.052)
  _add_capsule(arms_node, thumb_base, thumb_tip, 0.016, skin)

func _physics_process(delta: float) -> void:
 view_time += delta
 var keyboard := Vector2(float(Input.is_key_pressed(KEY_D))-float(Input.is_key_pressed(KEY_A)),float(Input.is_key_pressed(KEY_S))-float(Input.is_key_pressed(KEY_W)))
 var input_dir := keyboard.normalized() if keyboard.length()>0.1 else mobile_move
 var running := sprinting or Input.is_key_pressed(KEY_SHIFT)
 var speed := sprint_speed if running else walk_speed
 var direction := (transform.basis*Vector3(input_dir.x,0,input_dir.y)).normalized()
 if direction.length()>0.01:
  velocity.x=direction.x*speed
  velocity.z=direction.z*speed
  noise_level=1.0 if running else 0.25
  footstep_timer-=delta
  if footstep_timer<=0.0:
   horror_audio.play_footstep(running)
   footstep_timer=0.30 if running else 0.52
 else:
  velocity.x=move_toward(velocity.x,0.0,speed*5.0*delta)
  velocity.z=move_toward(velocity.z,0.0,speed*5.0*delta)
  noise_level=0.0
  footstep_timer=0.0
 if not is_on_floor(): velocity.y-=gravity*delta
 else: velocity.y=0.0
 move_and_slide()
 if is_instance_valid(arms_node):
  var moving:=Vector2(velocity.x,velocity.z).length()>0.15
  var bob:=sin(view_time*(13.0 if running else 8.0))*0.004 if moving and is_on_floor() else 0.0
  arms_node.position=arms_home+Vector3(0.0,bob,0.0)

func set_mobile_move(value: Vector2) -> void: mobile_move=value.limit_length(1.0)
func set_sprinting(value: bool) -> void: sprinting=value
func look_by(delta_pixels: Vector2) -> void:
 rotate_y(-delta_pixels.x*look_sensitivity)
 head.rotate_x(-delta_pixels.y*look_sensitivity)
 head.rotation.x=clamp(head.rotation.x,deg_to_rad(-80),deg_to_rad(80))
func toggle_flashlight() -> void: flashlight.visible=not flashlight.visible
func _unhandled_input(event: InputEvent) -> void:
 if event is InputEventMouseMotion and Input.mouse_mode==Input.MOUSE_MODE_CAPTURED: look_by(event.relative)
 if event is InputEventKey and event.pressed and event.keycode==KEY_ESCAPE: Input.mouse_mode=Input.MOUSE_MODE_VISIBLE
