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
var arms_home := Vector3(0.34,-0.36,-0.58)
const PLAYER_ARMS_SCENE: PackedScene = preload("res://assets/player/fps_arms.glb")
func _ready():
 Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
 var arms:=PLAYER_ARMS_SCENE.instantiate()
 arms.name="FirstPersonArms"
 arms.scale=Vector3.ONE*0.55
 arms.position=arms_home
 arms_node=arms
 $Head/Camera3D.add_child(arms)
func _physics_process(delta):
 view_time+=delta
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
  var bob:=sin(view_time*(13.0 if running else 8.0))*0.012 if moving and is_on_floor() else 0.0
  arms_node.position=arms_home+Vector3(0.0,bob,0.0)
func set_mobile_move(value: Vector2): mobile_move=value.limit_length(1.0)
func set_sprinting(value: bool): sprinting=value
func look_by(delta_pixels: Vector2):
 rotate_y(-delta_pixels.x*look_sensitivity)
 head.rotate_x(-delta_pixels.y*look_sensitivity)
 head.rotation.x=clamp(head.rotation.x,deg_to_rad(-80),deg_to_rad(80))
func toggle_flashlight(): flashlight.visible=not flashlight.visible
func _unhandled_input(event):
 if event is InputEventMouseMotion and Input.mouse_mode==Input.MOUSE_MODE_CAPTURED: look_by(event.relative)
 if event is InputEventKey and event.pressed and event.keycode==KEY_ESCAPE: Input.mouse_mode=Input.MOUSE_MODE_VISIBLE
