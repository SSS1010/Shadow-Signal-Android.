extends CharacterBody3D
const MONSTER_SCENE: PackedScene = preload("res://assets/monsters/forest_monster.glb")
@export var hearing_distance := 18.0
@export var chase_speed := 3.7
var player: CharacterBody3D
var audio_system: Node
var alerted := false
var lost_sight_timer := 0.0
var attack_cooldown := 0.0
var monster_model: Node3D
var animation_player: AnimationPlayer

func _ready():
 player=get_parent().get_node("Player")
 audio_system=get_parent().get_node("HorrorAudio")
 monster_model=MONSTER_SCENE.instantiate()
 monster_model.name="ForestMonsterModel"
 monster_model.scale=Vector3.ONE*1.0
 add_child(monster_model)
 animation_player=_find_animation_player(monster_model)
 _play_animation(["Idle","idle","Stand"])
 var hit:=CollisionShape3D.new()
 var shape:=CapsuleShape3D.new()
 shape.radius=0.42
 shape.height=2.0
 hit.shape=shape
 hit.position.y=1.0
 add_child(hit)

func _find_animation_player(node: Node)->AnimationPlayer:
 if node is AnimationPlayer: return node
 for child in node.get_children():
  var found:=_find_animation_player(child)
  if found != null: return found
 return null

func _play_animation(names: Array):
 if animation_player == null: return
 for clip in names:
  if animation_player.has_animation(clip):
   if animation_player.current_animation != clip:
    animation_player.play(clip)
   return

func _physics_process(delta):
 if not is_instance_valid(player): return
 attack_cooldown=maxf(0.0,attack_cooldown-delta)
 var offset:=player.global_position-global_position
 offset.y=0
 var distance:=offset.length()
 if not alerted and distance<hearing_distance and player.noise_level>0.45:
  alerted=true
  audio_system.play_monster_alert()
 if alerted:
  if distance>1.35:
   var dir:=offset.normalized()
   velocity.x=move_toward(velocity.x,dir.x*chase_speed,10.0*delta)
   velocity.z=move_toward(velocity.z,dir.z*chase_speed,10.0*delta)
   look_at(Vector3(player.global_position.x,global_position.y,player.global_position.z),Vector3.UP)
   _play_animation(["Walk","walk","Run","run"])
  else:
   velocity.x=move_toward(velocity.x,0.0,12.0*delta)
   velocity.z=move_toward(velocity.z,0.0,12.0*delta)
   _play_animation(["Attack","attack","Melee_Hold"])
  if distance>hearing_distance*2.2:
   lost_sight_timer+=delta
   if lost_sight_timer>2.5:
    alerted=false
    lost_sight_timer=0.0
   _play_animation(["Idle","idle","Stand"])
 else:
  velocity.x=move_toward(velocity.x,0.0,delta)
  velocity.z=move_toward(velocity.z,0.0,delta)
  _play_animation(["Idle","idle","Stand"])
 if not is_on_floor(): velocity.y-=9.8*delta
 else: velocity.y=0
 move_and_slide()
