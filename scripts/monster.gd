extends CharacterBody3D
@export var hearing_distance := 18.0
@export var chase_speed := 3.7
var player: CharacterBody3D
var audio_system: Node
var alerted := false
func _ready():
 player=get_parent().get_node("Player")
 audio_system=get_parent().get_node("HorrorAudio")
 _make_model()
func _make_model():
 var dark:=StandardMaterial3D.new()
 dark.albedo_color=Color(0.065,0.035,0.045)
 dark.roughness=0.95
 var torso:=MeshInstance3D.new()
 var capsule:=CapsuleMesh.new()
 capsule.radius=0.48
 capsule.height=2.2
 torso.mesh=capsule
 torso.material_override=dark
 torso.position.y=1.1
 add_child(torso)
 var head:=MeshInstance3D.new()
 var sphere:=SphereMesh.new()
 sphere.radius=0.38
 sphere.height=0.76
 head.mesh=sphere
 head.material_override=dark
 head.position=Vector3(0,2.25,-0.04)
 add_child(head)
 var glow:=StandardMaterial3D.new()
 glow.albedo_color=Color(1,0.02,0.01)
 glow.emission_enabled=true
 glow.emission=Color(1,0.01,0.005)
 glow.emission_energy_multiplier=2.5
 for side in [-1.0,1.0]:
  var eye:=MeshInstance3D.new()
  var eye_mesh:=SphereMesh.new()
  eye_mesh.radius=0.065
  eye.mesh=eye_mesh
  eye.material_override=glow
  eye.position=Vector3(side*0.15,2.3,-0.36)
  add_child(eye)
 var hit:=CollisionShape3D.new()
 var shape:=CapsuleShape3D.new()
 shape.radius=0.4
 shape.height=2.0
 hit.shape=shape
 hit.position.y=1.0
 add_child(hit)
func _physics_process(delta):
 if not is_instance_valid(player): return
 var offset:=player.global_position-global_position
 offset.y=0
 var distance:=offset.length()
 if not alerted and distance<hearing_distance and player.noise_level>0.7:
  alerted=true
  audio_system.play_monster_alert()
 if alerted:
  if distance>1.6:
   var dir:=offset.normalized()
   velocity.x=dir.x*chase_speed
   velocity.z=dir.z*chase_speed
   look_at(Vector3(player.global_position.x,global_position.y,player.global_position.z),Vector3.UP)
  else:
   velocity.x=0
   velocity.z=0
  if distance>hearing_distance*1.8: alerted=false
 else:
  velocity.x=move_toward(velocity.x,0.0,delta)
  velocity.z=move_toward(velocity.z,0.0,delta)
 if not is_on_floor(): velocity.y-=9.8*delta
 else: velocity.y=0
 move_and_slide()
