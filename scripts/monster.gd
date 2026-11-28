extends CharacterBody3D

const MONSTER_SCENE: PackedScene = preload("res://assets/monsters/forest_monster.glb")

@export var hearing_distance := 20.0
@export var chase_speed := 5.0
@export var acceleration := 12.0
@export var stop_distance := 1.15
@export var model_scale := 0.65

var player: CharacterBody3D
var audio_system: Node
var alerted := false
var lost_target_timer := 0.0
var monster_model: Node3D
var animation_player: AnimationPlayer

func _ready() -> void:
	player = get_parent().get_node_or_null("Player") as CharacterBody3D
	audio_system = get_parent().get_node_or_null("HorrorAudio")
	monster_model = MONSTER_SCENE.instantiate() as Node3D
	if monster_model:
		monster_model.name = "ForestMonsterModel"
		monster_model.scale = Vector3.ONE * model_scale
		add_child(monster_model)
		animation_player = _find_animation_player(monster_model)
		_play_animation(["Idle", "idle", "Stand"])
	var hit := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.radius = 0.34
	shape.height = 1.55
	hit.shape = shape
	hit.position.y = 0.78
	add_child(hit)

func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for child in node.get_children():
		var found := _find_animation_player(child)
		if found != null:
			return found
	return null

func _play_animation(names: Array) -> void:
	if animation_player == null:
		return
	for clip in names:
		if animation_player.has_animation(clip):
			if animation_player.current_animation != clip:
				animation_player.play(clip)
			return

func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		return
	var offset := player.global_position - global_position
	offset.y = 0.0
	var distance := offset.length()
	if not alerted and distance <= hearing_distance and player.noise_level >= 0.45:
		alerted = true
		lost_target_timer = 0.0
		if is_instance_valid(audio_system) and audio_system.has_method("play_monster_alert"):
			audio_system.play_monster_alert()
	if alerted:
		if distance > stop_distance:
			var direction := offset.normalized()
			velocity.x = move_toward(velocity.x, direction.x * chase_speed, acceleration * delta)
			velocity.z = move_toward(velocity.z, direction.z * chase_speed, acceleration * delta)
			look_at(Vector3(player.global_position.x, global_position.y, player.global_position.z), Vector3.UP)
			_play_animation(["Run", "run", "Walk", "walk"])
		else:
			velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
			velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)
			_play_animation(["Attack", "attack", "Melee_Hold", "Idle"])
		if distance > hearing_distance * 2.2:
			lost_target_timer += delta
			if lost_target_timer >= 3.0:
				alerted = false
				lost_target_timer = 0.0
				_play_animation(["Idle", "idle", "Stand"])
		else:
			lost_target_timer = 0.0
	else:
		velocity.x = move_toward(velocity.x, 0.0, acceleration * delta)
		velocity.z = move_toward(velocity.z, 0.0, acceleration * delta)
		_play_animation(["Idle", "idle", "Stand"])
	if not is_on_floor():
		velocity.y -= 9.8 * delta
	else:
		velocity.y = 0.0
	move_and_slide()
